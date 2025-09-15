package com.example.methodchannel_app

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.example.methodchannel/message"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "getMessage1" -> {
                    // Primeira mensagem personalizada
                    val message = "👋 Olá! Aqui é a Gabriela, e esta é a primeira mensagem vinda direto do Android nativo."
                    result.success(message)
                }
                "getMessage2" -> {
                    // Segunda mensagem personalizada
                    val message = "🚀 Comunicação estabelecida com sucesso! Flutter e Android estão conversando perfeitamente neste app."
                    result.success(message)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }
}
