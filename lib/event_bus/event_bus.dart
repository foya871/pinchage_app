import 'dart:async';

import 'package:event_bus/event_bus.dart';

class _EventBus {
  final _bus = EventBus();

  void fire(dynamic event) => _bus.fire(event);

  StreamSubscription<T> listen<T>(void Function(T e) onEvent,
      {bool Function(T e)? test}) {
    var stream = _bus.on<T>();
    if (test != null) {
      stream = stream.where(test);
    }
    return stream.listen(onEvent);
  }
}

// ignore: non_constant_identifier_names
final EventBusInst = _EventBus();

///刷新搜索页面和视频结果
class SearchEvent {
  String keyword;
  SearchEvent(this.keyword);
}

///探花实录视频过滤排序筛选
class VideoFilterEvent {
  int sortType;
  VideoFilterEvent(this.sortType);
}

///关注，刷新个人主页
class FollowEvent {
  bool isAttention;
  int toUserId;
  FollowEvent(this.toUserId, this.isAttention);
}
