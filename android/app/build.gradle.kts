// The app id lives in android/gradle.properties (quikjob.applicationId): the live Play listing is
// com.quikjob.quikjob, so a new build replaces the old app only if this stays the same.
val appId = providers.gradleProperty("quikjob.applicationId").get()

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = appId
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = appId
        // Same floor as the live app (Play rejects bundles below 24 since Dec 2026).
        minSdk = maxOf(24, flutter.minSdkVersion)
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // AdMob app id, from android/gradle.properties (quikjob.admobAppId)
        manifestPlaceholders["admobAppId"] = providers.gradleProperty("quikjob.admobAppId").get()
    }

    buildTypes {
        release {
            // shortcut: release builds use debug keys; wire the live keystore (key.properties) before any store build.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
