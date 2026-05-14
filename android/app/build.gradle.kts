// ================= PLUGINS PRINCIPALES =================

plugins {

    // Plugin Android
    id("com.android.application")

    // Plugin Kotlin
    id("kotlin-android")

    // 🔥 Plugin Google Services (Firebase)
    id("com.google.gms.google-services")

    // Plugin Flutter (debe ir después)
    id("dev.flutter.flutter-gradle-plugin")
}



// ================= CONFIGURACIÓN ANDROID =================

android {

    // Namespace de tu app
    namespace = "com.example.wisd_app"

    // SDK de compilación Flutter
    compileSdk = flutter.compileSdkVersion

    // NDK Flutter
    ndkVersion = flutter.ndkVersion



    // ================= JAVA =================
    compileOptions {

        // Compatibilidad Java 17
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }



    // ================= KOTLIN =================
    kotlinOptions {

        // JVM 17
        jvmTarget = JavaVersion.VERSION_17.toString()
    }



    // ================= CONFIGURACIÓN APP =================
    defaultConfig {

        // ID único de tu aplicación (debe coincidir con Firebase)
        applicationId = "com.example.wisd_app"

        // SDK mínimo
        minSdk = flutter.minSdkVersion

        // SDK objetivo
        targetSdk = flutter.targetSdkVersion

        // Versión app
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }



    // ================= TIPOS DE COMPILACIÓN =================
    buildTypes {

        release {

            // Firma temporal debug
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}



// ================= FLUTTER =================

flutter {

    // Ruta base del proyecto
    source = "../.."
}



// ================= DEPENDENCIAS =================

dependencies {

    // Firebase BOM (controla versiones automáticamente)
    implementation(platform("com.google.firebase:firebase-bom:33.5.1"))

    // Firebase Authentication
    implementation("com.google.firebase:firebase-auth")
}