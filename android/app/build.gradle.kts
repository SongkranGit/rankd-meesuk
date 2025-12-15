plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("dev.flutter.flutter-gradle-plugin")
}


android {
    namespace = "com.rankdmeesuk"
    //noinspection GradleDependency
    compileSdk = 36
    ndkVersion = "29.0.14206865"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.rankdmeesuk"
        minSdk = 23
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        //noinspection OldTargetApi
        targetSdk= 36
    }

    signingConfigs {
        create("release") {
            storeFile = file("rankd-keystore.jks")
            storePassword = "rankd1234"
            keyAlias = "rankd"
            keyPassword = "rankd1234"
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = true           // เปิดการย่อโค้ด
            isShrinkResources = true
            ndk.debugSymbolLevel = "FULL"
        }
    }
    buildToolsVersion = "36.0.0"
}

flutter {
    source = "../.."
}

dependencies {
    implementation("androidx.activity:activity:1.12.1")
    implementation("androidx.activity:activity-ktx:1.12.1")
    implementation("androidx.core:core-ktx:1.17.0")
}