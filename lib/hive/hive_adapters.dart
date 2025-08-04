import 'package:hive_ce/hive.dart';

import '../zim/im_conversation_model.dart';
import '../zim/im_message_model.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([
  AdapterSpec<IMConversationModel>(),
  AdapterSpec<IMMessageModel>(),
  AdapterSpec<IMContentModel>(),
])
// Annotations must be on some element
// ignore: unused_element
void _() {}
