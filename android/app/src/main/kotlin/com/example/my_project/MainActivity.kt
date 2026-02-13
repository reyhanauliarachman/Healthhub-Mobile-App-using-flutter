package com.example.my_project

import android.content.Context
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory
import io.flutter.plugin.common.StandardMessageCodec
import android.view.View
import android.widget.TextView  // Example import, replace with your own view if needed

class MainActivity: FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        flutterEngine
            .platformViewsController
            .registry
            .registerViewFactory("your_view_type", YourPlatformViewFactory(this))
    }
}

class YourPlatformViewFactory(private val context: Context) : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: Context?, viewId: Int, args: Any?): PlatformView {
        return YourPlatformView(context!!)
    }
}

class YourPlatformView(context: Context) : PlatformView {
    private val view: View = TextView(context)  // Example view, replace with your own

    override fun getView(): View {
        return view
    }

    override fun dispose() {
        // Dispose of resources if needed
    }
}
