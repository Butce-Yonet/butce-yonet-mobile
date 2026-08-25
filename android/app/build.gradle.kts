plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.butceyonet.butce_yonet"
    // Pinned rather than `flutter.compileSdkVersion`: that auto-selects the
    // max SDK any plugin asks for (flutter_secure_storage wants 37), but
    // this machine's SDK 37 install is a mismatched preview build
    // ("android-37.0" instead of "android-37"). SDK 36 is fully installed
    // and APIs are backward compatible, so this is safe.
    compileSdk = 36
    // No plugin here builds native (C++/JNI) code, and the SDK's NDK
    // component isn't installed on this machine — pinning it just makes
    // AGP validate a directory that doesn't exist.

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.butceyonet.butce_yonet"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
