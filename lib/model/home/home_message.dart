import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:pinchage_app/model/community/province_model.dart';
import 'package:pinchage_app/model/home/home_selected_data_model.dart';
import 'package:pinchage_app/model/meet/meet_price_range_model.dart';
import 'package:pinchage_app/model/meet/meet_type_model.dart';
import 'package:pinchage_app/model/meet/meet_user_list_model.dart';

class HomeMessage<T> {
  final MessageType type;
  final SelectStep step;
  final String content;
  final List<T>? options;
  final HomeSelectedDataModel? selectedSnapshot;
  final List<MeetUserListModel>? usersSnapshot;
  final RxBool usersShowAll;

  HomeMessage({
    required this.type,
    required this.step,
    required this.content,
    this.options,
    this.selectedSnapshot,
    this.usersSnapshot,
    RxBool? usersShowAll,
  }) : usersShowAll = usersShowAll ?? false.obs;
}

enum MessageType {
  question,
  answer,
}

enum SelectStep {
  need,
  province,
  type,
  price,
  ensure,
  result,
  noNeed,
  noResult,
}

extension SelectStepExtension on SelectStep {
  SelectStep next() {
    final nextIndex = index + 1;
    if (nextIndex >= SelectStep.values.length) return this;
    return SelectStep.values[nextIndex];
  }
}

extension ProvinceDisplayText on ProvinceModel {
  String get displayText => name ?? '';
}

extension MeetTypeDisplayText on MeetTypeModel {
  String get displayText => typeName ?? '';
}

extension MeetPriceRangeDisplayText on MeetPriceRangeModel {
  String get displayText => desc ?? '';
}
