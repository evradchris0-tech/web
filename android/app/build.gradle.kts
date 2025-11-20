plugins {
    id("com.android.application")
    id("kotlin-android")

    // Google Services plugin
    id("com.google.gms.google-services")

    // Flutter plugin ALWAYS after Kotlin + Android
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "cm.yaounde.g1.projetutore2026"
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
        applicationId = "cm.yaounde.g1.projetutore2026"
        minSdk = 23
        targetSdk = 35
        versionCode = 1
        versionName = "1.0.0"
        resourceConfigurations += listOf("fr", "en")
    }

    buildTypes {
        release {
            // Pour release, à remplacer par une signature réelle
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    implementation(platform("com.google.firebase:firebase-bom:34.6.0"))
    implementation("com.google.firebase:firebase-analytics")
}
