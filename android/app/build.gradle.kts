import java.util.Properties

// The app id lives in android/gradle.properties (quikjob.applicationId): the live Play listing is
// com.quikjob.quikjob, so a new build replaces the old app only if this stays the same.
val appId = providers.gradleProperty("quikjob.applicationId").get()

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Firebase config of the live project, for push. The file is not in git (README); without it the app builds and
// runs, with push off.
if (file("google-services.json").exists()) apply(plugin = "com.google.gms.google-services")

// The live keystore (key.properties and quikjob.jks, not in git). Play accepts updates only with this key.
val keystore = Properties().apply {
    rootProject.file("key.properties").takeIf { it.exists() }?.inputStream()?.use { load(it) }
}

android {
    namespace = appId
    // flutter_local_notifications needs 37; targetSdk stays Flutter's
    compileSdk = maxOf(37, flutter.compileSdkVersion)
    ndkVersion = flutter.ndkVersion

    compileOptions {
        // java.time on Android below 8, needed by flutter_local_notifications
        isCoreLibraryDesugaringEnabled = true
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

    signingConfigs {
        if (!keystore.isEmpty) {
            create("release") {
                storeFile = file(keystore.getProperty("storeFile"))
                storePassword = keystore.getProperty("storePassword")
                keyAlias = keystore.getProperty("keyAlias")
                keyPassword = keystore.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            // debug keys only on a machine without the live keystore; Play refuses such a build
            signingConfig = signingConfigs.findByName("release") ?: signingConfigs.getByName("debug")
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

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
