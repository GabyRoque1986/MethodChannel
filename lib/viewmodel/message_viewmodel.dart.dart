import 'package:flutter/services.dart';
import 'package:methodchannel_app/model/message_model.dart.dart';


class MessageViewModel {
  static const platform = MethodChannel("com.example.methodchannel/message");

  Future<MessageModel> getNativeMessage1() async {
    try {
      final String result = await platform.invokeMethod("getMessage1");
      return MessageModel(result);
    } on PlatformException catch (e) {
      return MessageModel("Erro: ${e.message}");
    }
  }

  Future<MessageModel> getNativeMessage2() async {
    try {
      final String result = await platform.invokeMethod("getMessage2");
      return MessageModel(result);
    } on PlatformException catch (e) {
      return MessageModel("Erro: ${e.message}");
    }
  }
}
