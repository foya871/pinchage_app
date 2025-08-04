import 'dart:io';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tuple/tuple.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/enum.dart';
import 'package:pinchage_app/utils/extension.dart';

import 'upload_enum.dart';
import 'upload_model.dart';
import 'upload_utils.dart';

/// 上传图片或者视频组件
class UploadImageVideoView extends StatefulWidget {
  final UploadType type;
  final double width, height, radius; // 宽度、高度、圆角
  final int maxLength; // 最大上传数量
  final double spacing; // 图片间距
  final AddButtonPosition addButtonPosition; // 添加图片位置（起始、结尾）
  final String defaultAddImage; // 默认添加图片
  final String defaultDeleteImage; // 默认删除图片
  final double deleteImageSize; // 删除图片大小
  final Tuple4<double?, double?, double?, double?>
      deleteImagePositioned; // 删除图片位置
  final BoxFit fit; // 图片填充方式
  final List<String> imageFormat; // 图片格式白名单
  final List<String> videoFormat; // 视频格式白名单
  final bool isUploadImmediately; // 是否立即上传

  /// 上传成功回调：只在上传成功时被调用
  final Function(
    UploadType type,
    List<String> images,
    List<Tuple5<String, String, String, String, String>> videos,
  )? onSuccessCallback;

  /// 上传失败回调：只有当上传确实失败时才会调用
  final Function(UploadType type, UploadModel failedModel)? onErrorCallback;

  /// 上传中状态回调：true 开始上传，false 结束上传（无论成功或失败）
  final ValueCallback<bool>? uploadingCallBack;

  /// 选中检查回调：选中文件之后立即回调（originBytes + 本地 File）
  final Function(
    UploadType type,
    List<Uint8List> images,
    List<Tuple2<Uint8List, File?>> videos,
  )? onCheckCallback;

  const UploadImageVideoView({
    super.key,
    this.type = UploadType.common,
    this.width = 110,
    this.height = 110,
    this.radius = 8,
    this.maxLength = 9,
    this.spacing = 5,
    this.defaultAddImage = AppImagePath.app_default_upload_add,
    this.defaultDeleteImage = AppImagePath.app_default_upload_delete,
    this.deleteImageSize = 20,
    this.deleteImagePositioned = const Tuple4(null, null, null, null),
    this.fit = BoxFit.cover,
    this.imageFormat = const [],
    this.videoFormat = const [],
    this.isUploadImmediately = true,
    this.onSuccessCallback,
    this.onErrorCallback,
    this.uploadingCallBack,
    this.onCheckCallback,
    this.addButtonPosition = AddButtonPosition.last,
  });

  @override
  State<UploadImageVideoView> createState() => _UploadImageVideoViewState();
}

class _UploadImageVideoViewState extends State<UploadImageVideoView> {
  ValueNotifier<List<UploadModel>> uploads = ValueNotifier([]);
  var _uploadType = RequestType.common;

  /// 已成功上传的图片路径列表
  List<String> successImages = [];

  /// 已成功上传的视频元信息列表
  List<Tuple5<String, String, String, String, String>> successVideos = [];

  /// "待校验/预览"的原始图片字节
  List<Uint8List> checkImages = [];

  /// "待校验/预览"的原始视频字节 + 本地 File 引用
  List<Tuple2<Uint8List, File?>> checkVideos = [];

  @override
  void initState() {
    initUploadType();
    super.initState();
  }

  void initUploadType() {
    if (widget.type == UploadType.common) {
      _uploadType = RequestType.common;
    } else if (widget.type == UploadType.image) {
      _uploadType = RequestType.image;
    } else if (widget.type == UploadType.video) {
      _uploadType = RequestType.video;
    }
  }

  /// 对于 isUploadImmediately == false 场景，外层可以通过 GlobalKey 调用此方法
  /// 来手动启动所有待上传项的上传（图片 + 视频）。
  void startAllUploads() {
    for (var model in uploads.value) {
      if (model.status == UploadStatus.queuing) {
        if (model.type == UploadType.image) {
          _uploadImage(model);
        } else {
          _uploadVideo(model);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<UploadModel>>(
      valueListenable: uploads,
      builder: (context, list, child) {
        // 如果只允许上传 1 个文件，单独渲染"占位或缩略图"
        if (widget.maxLength == 1) {
          return list.isNotEmpty
              ? _buildImageItemView(list.first)
              : _buildAddButtonView();
        }

        // 多个文件时，使用 Wrap 自动换行
        return Wrap(
          spacing: widget.spacing,
          runSpacing: widget.spacing,
          children: [
            if (widget.addButtonPosition == AddButtonPosition.first &&
                list.length < widget.maxLength)
              _buildAddButtonView(),
            ...list.map((model) => _buildImageItemView(model)),
            if (widget.addButtonPosition == AddButtonPosition.last &&
                list.length < widget.maxLength)
              _buildAddButtonView(),
          ],
        );
      },
    );
  }

  /// 构建 "添加" 按钮视图
  Widget _buildAddButtonView() {
    return ImageView(
      src: widget.defaultAddImage,
      width: widget.width,
      height: widget.height,
      borderRadius: BorderRadius.circular(widget.radius),
      fit: BoxFit.fill,
    ).onOpaqueTap(_pickImageVideo);
  }

  Widget _buildImageItemView(UploadModel model) {
    final t = widget.deleteImagePositioned;
    final double? top = t.item1;
    final double? left = t.item2;
    final double? right = t.item3;
    final double? bottom = t.item4;

    // 计算缩略图因 delete 按钮溢出需要的偏移
    final double overflowLeft = (left != null && left < 0) ? -left : 0;
    final double overflowRight = (right != null && right < 0) ? -right : 0;
    final double overflowTop = (top != null && top < 0) ? -top : 0;
    final double overflowBottom = (bottom != null && bottom < 0) ? -bottom : 0;

    final double imageWidth =
        widget.width - overflowLeft - overflowRight; // 缩略图实际宽度
    final double imageHeight =
        widget.height - overflowTop - overflowBottom; // 缩略图实际高度

    final double offsetX = overflowLeft;
    final double offsetY = overflowTop;

    // 删除按钮
    final Widget deleteBtn = ImageView(
      src: widget.defaultDeleteImage,
      width: widget.deleteImageSize,
      height: widget.deleteImageSize,
    ).onOpaqueTap(() => removeImageOrVideo(model));

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        clipBehavior: Clip.none, // 允许删除按钮溢出
        children: [
          // 缩略图
          Positioned(
            left: offsetX,
            top: offsetY,
            width: imageWidth,
            height: imageHeight,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(widget.radius),
              child: Image.memory(
                model.thumbnailImage,
                width: imageWidth,
                height: imageHeight,
                fit: widget.fit,
              ),
            ),
          ),

          // "上传中"进度指示
          if (model.status == UploadStatus.uploading && model.progress < 1)
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: widget.height / 2,
                    height: widget.height / 2,
                    child: CircularProgressIndicator(
                      value: model.progress,
                      strokeWidth: 3,
                      valueColor: const AlwaysStoppedAnimation(Colors.white),
                    ),
                  ),
                  Text(
                    "${(model.progress * 100).toInt()}%",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.w,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

          // "上传失败"重试按钮（图片/视频都走此处，内部再判断类型）
          if (model.status == UploadStatus.error)
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      // 先把状态重新置为 Queuing，并回调一次 onCheckCallback
                      model.status = UploadStatus.queuing;
                      model.progress = 0;
                      setState(() {});

                      widget.uploadingCallBack?.call(true);

                      widget.onCheckCallback
                          ?.call(widget.type, checkImages, checkVideos);

                      // 根据类型调用不同的重试方法
                      if (model.type == UploadType.image) {
                        _uploadImage(model);
                      } else {
                        _uploadVideo(model);
                      }
                    },
                    icon: Icon(
                      Icons.refresh,
                      color: Colors.white,
                      size: widget.height / 3,
                    ),
                  ),
                  const Text(
                    "点击重试",
                    style: TextStyle(color: Colors.redAccent),
                  ),
                ],
              ),
            ),

          // 删除按钮
          Positioned(
            top: top,
            bottom: top == null ? bottom : null,
            left: left,
            right: left == null ? right : null,
            width: widget.deleteImageSize,
            height: widget.deleteImageSize,
            child: deleteBtn,
          ),
        ],
      ),
    );
  }

  /// 打开相册，选中图片/视频
  Future<void> _pickImageVideo() async {
    // ======================= 权限请求 =======================
    if (kIsWeb) {
      // Web platform doesn't need permission requests
    } else if (Platform.isIOS) {
      if (await Permission.photos.isDenied) {
        await Permission.photos.request();
      }
    } else if (Platform.isAndroid) {
      if (await Permission.storage.isDenied) {
        await Permission.storage.request();
      }
    }

    // ======================= 调用相册选择 =======================
    if (kIsWeb) {
      // Web platform implementation
      FileType type = _uploadType == RequestType.image
          ? FileType.image
          : _uploadType == RequestType.video
              ? FileType.video
              : FileType.any;

      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: type,
        allowMultiple: true,
        allowedExtensions: type == FileType.custom
            ? (_uploadType == RequestType.image
                ? widget.imageFormat
                : widget.videoFormat)
            : null,
      );

      if (result == null || result.files.isEmpty) return;

      // 通知外层"开始上传"状态
      widget.uploadingCallBack?.call(true);

      for (var file in result.files) {
        // 二次校验，防止跨多次 pick 导致超过 maxLength
        if (uploads.value.length >= widget.maxLength) break;

        if (file.bytes == null) continue;

        Uint8List thumbnailBytes;
        if (_uploadType == RequestType.video) {
          // 为视频生成缩略图
          thumbnailBytes = await _generateVideoThumbnail(file.bytes!);
        } else {
          thumbnailBytes = file.bytes!;
        }

        final model = UploadModel(
          type: _uploadType == RequestType.image
              ? UploadType.image
              : UploadType.video,
          path: "",
          status: UploadStatus.queuing,
          progress: 0,
          originBytes: file.bytes!,
          thumbnailImage: thumbnailBytes,
          fileSuffix: file.extension ?? "",
        );

        if (_uploadType == RequestType.image) {
          if (widget.imageFormat.isNotEmpty &&
              !widget.imageFormat.contains(file.extension?.toLowerCase())) {
            showToast("图片格式仅支持：${widget.imageFormat.join('、')}");
            continue;
          }
          _uploadImage(model);
        } else {
          if (widget.videoFormat.isNotEmpty &&
              !widget.videoFormat.contains(file.extension?.toLowerCase())) {
            showToast("视频格式仅支持：${widget.videoFormat.join('、')}");
            continue;
          }
          _uploadVideo(model);
        }
      }
    } else {
      // Native platform implementation
      List<AssetEntity>? assets = await AssetPicker.pickAssets(
        Get.context!,
        pickerConfig: AssetPickerConfig(
          maxAssets: widget.maxLength - uploads.value.length,
          requestType: _uploadType,
        ),
      );
      if (assets == null || assets.isEmpty) return;

      // 通知外层"开始上传"状态
      widget.uploadingCallBack?.call(true);

      for (var asset in assets) {
        // 二次校验，防止跨多次 pick 导致超过 maxLength
        if (uploads.value.length >= widget.maxLength) break;

        Uint8List? originBytes = await asset.originBytes;
        Uint8List? thumbnailImage = await asset.thumbnailData;
        if (originBytes == null || thumbnailImage == null) continue;
        final type =
            asset.type == AssetType.image ? UploadType.image : UploadType.video;
        var suffix = await asset.mimeTypeAsync;
        suffix = suffix?.split("/").last ?? "";

        final model = UploadModel(
          type: type,
          path: "",
          status: UploadStatus.queuing,
          progress: 0,
          originBytes: originBytes,
          thumbnailImage: thumbnailImage,
          fileSuffix: suffix,
          assetEntity: type == UploadType.video ? asset : null,
        );

        // 图片格式校验
        if (asset.type == AssetType.image) {
          if (widget.imageFormat.isNotEmpty &&
              !widget.imageFormat.contains(suffix)) {
            showToast("图片格式仅支持：${widget.imageFormat.join('、')}");
            continue;
          }
          _uploadImage(model);
        } else {
          // 视频格式校验
          if (widget.videoFormat.isNotEmpty &&
              !widget.videoFormat.contains(suffix)) {
            showToast("视频格式仅支持：${widget.videoFormat.join('、')}");
            continue;
          }
          _uploadVideo(model);
        }
      }
    }
  }

  /// 生成视频缩略图
  Future<Uint8List> _generateVideoThumbnail(Uint8List videoBytes) async {
    if (kIsWeb) {
      // 在 web 平台上，创建一个 128x128 的黑色背景图片
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      final paint = Paint()..color = Colors.black;
      canvas.drawRect(const Rect.fromLTWH(0, 0, 128, 128), paint);
      final picture = recorder.endRecording();
      final img = await picture.toImage(128, 128);
      final byteData = await img.toByteData(format: ui.ImageByteFormat.png);
      return byteData!.buffer.asUint8List();
    } else {
      // 移动平台使用 AssetEntity 的 thumbnailData
      return videoBytes;
    }
  }

  /// 上传图片
  void _uploadImage(UploadModel uploadModel) async {
    // 加入队列并把原始 bytes 放到 checkImages
    uploads.value = [...uploads.value, uploadModel];
    checkImages.add(uploadModel.originBytes);

    // 通知外层 "新的待校验图片已加入"
    widget.onCheckCallback?.call(widget.type, checkImages, checkVideos);

    if (!widget.isUploadImmediately) return;

    // 真正调用上传工具，onProgress 更新进度
    UploadUtils.uploadImage(uploadModel, (progress) {
      uploadModel.status = UploadStatus.uploading;
      uploadModel.progress = progress;
      setState(() {});
    }).then((result) {
      if (result != null && result.path.isNotEmpty) {
        // 上传成功
        uploadModel.path = result.path;
        uploadModel.status = UploadStatus.success;
        successImages.add(result.path);
        setState(() {});
        widget.onSuccessCallback
            ?.call(widget.type, successImages, successVideos);
      } else {
        // 上传失败
        uploadModel.status = UploadStatus.error;
        setState(() {});
        widget.onErrorCallback?.call(widget.type, uploadModel);
      }
      // 无论成功还是失败，都通知外层 "结束上传"
      widget.uploadingCallBack?.call(false);
    });
  }

  /// 上传视频
  void _uploadVideo(UploadModel uploadModel) async {
    // 加入队列并把 originBytes + 本地 File 放到 checkVideos
    uploads.value = [...uploads.value, uploadModel];

    if (kIsWeb) {
      // Web platform doesn't have AssetEntity
      checkVideos.add(Tuple2(uploadModel.originBytes, null));
    } else {
      final asset = uploadModel.assetEntity;
      if (asset == null) {
        // 如果意外缺少 AssetEntity，直接当作失败
        uploadModel.status = UploadStatus.error;
        setState(() {});
        widget.onErrorCallback?.call(widget.type, uploadModel);
        return;
      }
      checkVideos.add(Tuple2(uploadModel.originBytes, await asset.originFile));
    }

    widget.onCheckCallback?.call(widget.type, checkImages, checkVideos);

    if (!widget.isUploadImmediately) return;

    UploadUtils.uploadVideo(
      bytes: uploadModel.originBytes,
      title: kIsWeb
          ? uploadModel.fileSuffix
          : uploadModel.assetEntity?.title ?? "",
      duration: kIsWeb ? 0 : uploadModel.assetEntity?.duration ?? 0,
      onProgress: (progress) {
        uploadModel.status = UploadStatus.uploading;
        uploadModel.progress = progress;
        setState(() {});
      },
      complete: (result) {
        if (result != null && result.item1.isNotEmpty) {
          uploadModel.path = result.item1;
          uploadModel.status = UploadStatus.success;
          successVideos.add(result);
          setState(() {});
          widget.onSuccessCallback
              ?.call(widget.type, successImages, successVideos);
        } else {
          uploadModel.status = UploadStatus.error;
          setState(() {});
          widget.onErrorCallback?.call(widget.type, uploadModel);
        }
        widget.uploadingCallBack?.call(false);
      },
    );
  }

  /// 删除或取消上传
  void removeImageOrVideo(UploadModel uploadModel) {
    if (uploadModel.status == UploadStatus.uploading) {
      final taskId = UploadUtils.generateTaskId(uploadModel.originBytes);
      UploadUtils.cancelUpload(taskId);
      uploadModel.status = UploadStatus.error;
    } else if (uploadModel.status == UploadStatus.success) {
      if (uploadModel.type == UploadType.image) {
        successImages.remove(uploadModel.path);
      } else {
        successVideos.removeWhere((video) => video.item1 == uploadModel.path);
      }
    }

    // 从 checkImages / checkVideos 中移除
    if (uploadModel.type == UploadType.image) {
      checkImages.remove(uploadModel.originBytes);
    } else {
      checkVideos
          .removeWhere((tuple) => tuple.item1 == uploadModel.originBytes);
    }

    // 从上传列表中真正移除
    uploads.value.remove(uploadModel);
    uploads.value = [...uploads.value];

    // 通知外层"最新待校验数据"
    widget.onCheckCallback?.call(widget.type, checkImages, checkVideos);

    // 删除成功与上传成功公用一个回调
    widget.onSuccessCallback?.call(widget.type, successImages, successVideos);
  }

  @override
  void dispose() {
    // 先取消所有正在上传的任务
    for (var model in uploads.value) {
      if (model.status == UploadStatus.uploading) {
        final taskId = UploadUtils.generateTaskId(model.originBytes);
        UploadUtils.cancelUpload(taskId);
      }
    }
    uploads.value.clear();
    uploads.dispose();
    super.dispose();
  }
}
