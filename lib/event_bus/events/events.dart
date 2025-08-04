import 'package:pinchage_app/model/community/community_model.dart';

import '../../utils/enum.dart';

class SocketEvent {
  String data;
  SocketEvent(this.data);
}

class LocationEvent {
  int loadType;
  String provinces;
  String cityName;
  LocationEvent(this.loadType, this.provinces, this.cityName);
}

class ClearLocationEvent {
  int loadType;
  String cityName;
  ClearLocationEvent(this.loadType, this.cityName);
}

class BloggerRefreshEvent {
  String tabName;
  BloggerRefreshEvent(this.tabName);
}

class VideoLayoutEvent {
  VideoLayout layout;
  VideoLayoutEvent(this.layout);
}

class ClearMessageEvent {
  int conversationId;
  bool clearConversation;
  ClearMessageEvent(this.conversationId, this.clearConversation);
}

class ShortPlayerPageChangeEvent {
  CommunityModel? base;
  CommunityModel? detail;
  ShortPlayerPageChangeEvent(this.base, this.detail);
}

class ShortPlayerDetailLoadedEvent {
  CommunityModel detail;
  ShortPlayerDetailLoadedEvent(this.detail);
}

class EditClassifyEvent {}

class DiscoveryEvent {
  Map<String, dynamic> map;
  DiscoveryEvent(this.map);
}

class CityChangeEvent {
  String cityName;
  String provinceName;
  CityChangeEvent(this.cityName, this.provinceName);
}

class CityNameEvent {
  String cityName;
  CityNameEvent(this.cityName);
}
