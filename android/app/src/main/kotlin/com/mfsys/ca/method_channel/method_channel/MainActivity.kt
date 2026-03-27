//package com.mfsys.ca.method_channel.method_channel
//
//import android.os.BatteryManager
//import android.content.Context
//import io.flutter.embedding.android.FlutterActivity
//import io.flutter.embedding.engine.FlutterEngine
//import io.flutter.plugin.common.MethodChannel
//
//class MainActivity: FlutterActivity() {
//
//    private val CHANNEL = "com.mfsys.ca.method_channel.method_channel"
//
//    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
//        super.configureFlutterEngine(flutterEngine)
//
//        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
//            .setMethodCallHandler { call, result ->
//
//                if (call.method == "getBatteryLevel") {
//
//                    val batteryManager =
//                        getSystemService(Context.BATTERY_SERVICE) as BatteryManager
//
//                    val batteryLevel =
//                        batteryManager.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY)
//
//                    result.success(batteryLevel)
//
//                } else {
//                    result.notImplemented()
//                }
//            }
//    }
//}
package com.mfsys.ca.method_channel.method_channel

import android.os.BatteryManager
import android.os.Build.MODEL
import android.content.Context
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import retrofit2.Call
import retrofit2.http.GET
import retrofit2.Retrofit
import retrofit2.converter.gson.GsonConverterFactory
import com.google.gson.Gson


class MainActivity: FlutterActivity() {

    private val CHANNEL = "com.mfsys.ca.method_channel.method_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getBatteryLevel" -> {
                        val batteryManager =
                            getSystemService(Context.BATTERY_SERVICE) as BatteryManager

                        val batteryLevel =
                            batteryManager.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY)

                        result.success(batteryLevel)
                    }

                    "getDeviceModel" -> {
                        result.success(android.os.Build.MODEL)
                    }

                    "getApiData" -> {
                        fetchApi(result)
                    }

                    "sendUser" -> {
                        val args = call.arguments as? Map<String, Any>
                        if (args != null) {
                            val name = args["name"] as? String ?: ""
                            val age = args["age"] as? Int ?: 0

                            result.success("name: $name age: $age")
                        } else {
                            result.error("INVALID_ARGS", "Arguments are null", null)
                        }
                    }
                    "getList" -> {

                        val fontList = listOf(
                            "Black Bold",
                            "Light",
                            "Extra Bold",
                            "Regular"
                        )
                        result.success(fontList)
                    }
                }
            }
    }
    interface ApiService {
        @GET("posts/1")
        fun getPost(): Call<Post>

    }

    val retrofit = Retrofit.Builder()
        .baseUrl("https://jsonplaceholder.typicode.com/")
        .addConverterFactory(GsonConverterFactory.create()).build()

    val apiService = retrofit.create(ApiService::class.java)

    private fun fetchApi(result: MethodChannel.Result) {
        val retrofit = Retrofit.Builder()
            .baseUrl("https://jsonplaceholder.typicode.com/")
            .addConverterFactory(GsonConverterFactory.create())
            .build()

        val apiService = retrofit.create(ApiService::class.java)
        val call = apiService.getPost()

        call.enqueue(object : retrofit2.Callback<Post> {
            override fun onResponse(call: retrofit2.Call<Post>, response: retrofit2.Response<Post>) {
                if (response.isSuccessful) {
                    val post = response.body()
                    // Convert to JSON string to send to Flutter
                    val jsonString = Gson().toJson(post)
                    runOnUiThread {
                        result.success(jsonString)
                    }
                } else {
                    runOnUiThread {
                        result.error("API_ERROR", "Response not successful", null)
                    }
                }
            }

          override  fun onFailure(call: retrofit2.Call<Post>, t: Throwable) {
                runOnUiThread {
                    result.error("API_ERROR", t.message, null)
                }
            }
        })
    }


}

data class Post(
    val userId: Int,
    val id: Int,
    val title: String,
    val body: String
)