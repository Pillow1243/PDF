package com.byteforce.bargon

import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    override fun provideFlutterEngine(
        context: android.content.Context
    ): io.flutter.embedding.engine.FlutterEngine {
        return io.flutter.embedding.engine.FlutterEngine(context).also { engine ->
            engine.dartExecutor.executeDartEntrypoint(
                io.flutter.embedding.engine.dart.DartEntrypoint.construct()
            )
        }
    }
}
