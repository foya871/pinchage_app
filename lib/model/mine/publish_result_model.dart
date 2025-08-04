import 'package:json2dart_safe/json2dart.dart';
import 'package:pinchage_app/model/search/same_city_model.dart';
import 'package:pinchage_app/model/search/search_comic_model.dart';
import 'package:pinchage_app/model/search/search_post_model.dart';
import 'package:pinchage_app/model/search/search_topic_model.dart';
import 'package:pinchage_app/model/search/search_video_result_model.dart';

import '../comics/comics_book.dart';
import '../community/community_model.dart';
import '../community/community_topic_model.dart';
import '../video_base_model.dart';

class PublishResultModel {
  List<VideoBaseModel>? videoList;
  List<CommunityModel>? dynamicList;
  List<SameCityModel>? meetUserList;
  List<CommunityTopicModel>? topicList;
  List<ComicsBookModel>? comicsList;

  PublishResultModel({
    videoList,
    dynamicList,
    meetUserList,
    topicList,
    comicsList,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('videoList', videoList?.map((v) => v.toJson()).toList())
      ..put('dynamicList', dynamicList?.map((v) => v.toJson()).toList())
      ..put('meetUserList', meetUserList?.map((v) => v.toJson()).toList())
      ..put('topicList', topicList?.map((v) => v.toJson()).toList())
      ..put('comicsList', comicsList?.map((v) => v.toJson()).toList());
  }

  PublishResultModel.fromJson(Map<String, dynamic> json) {
    videoList = json.asList<VideoBaseModel>(
        'videoList', (v) => VideoBaseModel.fromJson(v as Map<String, dynamic>));
    dynamicList = json.asList<CommunityModel>('dynamicList',
        (v) => CommunityModel.fromJson(v as Map<String, dynamic>));
    meetUserList = json.asList<SameCityModel>('meetUserList',
        (v) => SameCityModel.fromJson(v as Map<String, dynamic>));
    topicList = json.asList<CommunityTopicModel>('topicList',
        (v) => CommunityTopicModel.fromJson(v as Map<String, dynamic>));
    comicsList = json.asList<ComicsBookModel>('comicsList',
        (v) => ComicsBookModel.fromJson(v as Map<String, dynamic>));
  }

  static PublishResultModel toBean(Map<String, dynamic> json) =>
      PublishResultModel.fromJson(json);
}
