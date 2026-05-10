plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.shootandglow.app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.shootandglow.app"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // ── Flavors ──────────────────────────────────────────────────────────────
    //
    // Three product flavors map 1-to-1 with the Dart entry points:
    //   dev      → lib/main_dev.dart
    //   staging  → lib/main_staging.dart
    //   prod     → lib/main_prod.dart
    //
    // Each flavor gets its own:
    //   • applicationId suffix  (allows parallel installs)
    //   • app label             (visible in the launcher)
    //   • signingConfig         (debug for dev/staging, release for prod)

    flavorDimensions += "environment"

    productFlavors {
        create("dev") {
            dimension = "environment"
            applicationIdSuffix = ".dev"
            versionNameSuffix = "-dev"
            resValue("string", "app_name", "ShootAndGlow Dev")
        }
        create("staging") {
            dimension = "environment"
            applicationIdSuffix = ".staging"
            versionNameSuffix = "-staging"
            resValue("string", "app_name", "ShootAndGlow Staging")
        }
        create("prod") {
            dimension = "environment"
            // no suffix — this is the real app
            resValue("string", "app_name", "ShootAndGlow")
        }
    }

    buildTypes {
        debug {
            // dev & staging use debug signing automatically
        }
        release {
            // TODO: Replace with your keystore signing config
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
}

flutter {
    source = "../.."
}
