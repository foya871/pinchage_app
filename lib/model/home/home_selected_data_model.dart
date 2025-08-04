import 'package:pinchage_app/model/community/province_model.dart';
import 'package:pinchage_app/model/meet/meet_type_model.dart';
import 'package:pinchage_app/model/meet/meet_price_range_model.dart';

class HomeSelectedDataModel {
  String? need;
  ProvinceModel? province;
  MeetTypeModel? type;
  MeetPriceRangeModel? price;

  String? get provinceName => province?.name;
  String? get typeName => type?.typeName;
  String? get priceName => price?.desc;

  bool get isComplete =>
      need != null && province != null && type != null && price != null;

  HomeSelectedDataModel copy() {
    return HomeSelectedDataModel()
      ..need = need
      ..province = province
      ..type = type
      ..price = price;
  }

  void clear() {
    need = null;
    province = null;
    type = null;
    price = null;
  }

  @override
  String toString() {
    return 'Need: $need Province: $provinceName, Type: $typeName, Price: $priceName';
  }
}
