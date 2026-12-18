import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    FileInputStream(keystorePropertiesFile).use { keystoreProperties.load(it) }
}

fun requireKeystoreProp(name: String, trimValue: Boolean = false): String {
    val raw = keystoreProperties.getProperty(name)
    val value = if (trimValue) raw?.trim() else raw
    return value?.takeIf { it.isNotEmpty() }
        ?: error("Propriedade '$name' ausente ou vazia em android/key.properties")
}

android {
    namespace = "br.com.jsambarreto.homecare_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "br.com.jsambarreto.homecare_app"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (keystorePropertiesFile.exists()) {
            create("release") {
                val storeFilePath = requireKeystoreProp("storeFile", trimValue = true)
                val resolvedStoreFile = file(storeFilePath)
                require(resolvedStoreFile.exists()) {
                    "Arquivo de keystore não encontrado em: ${resolvedStoreFile.absolutePath}"
                }

                keyAlias = requireKeystoreProp("keyAlias", trimValue = true)
                keyPassword = requireKeystoreProp("keyPassword")
                storePassword = requireKeystoreProp("storePassword")
                storeFile = resolvedStoreFile
            }
        }
    }

    buildTypes {
        release {
            signingConfig = if (keystorePropertiesFile.exists()) {
                signingConfigs.getByName("release")
            } else {
                logger.warn(
                    "AVISO: android/key.properties não encontrado. " +
                        "Build release assinado com a chave de debug (não aceito pelo Google Play)."
                )
                signingConfigs.getByName("debug")
            }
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