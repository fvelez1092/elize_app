import java.util.Properties
import java.io.FileInputStream
import com.android.build.api.dsl.ApplicationExtension


// Apply necessary plugins
plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Load keystore properties
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

// Load local properties
// def localProperties = new Properties()
// def localPropertiesFile = rootProject.file('local.properties')
// if (localPropertiesFile.exists()) {
//     localPropertiesFile.withReader('UTF-8') { reader ->
//         localProperties.load(reader)
//     }
// }

// Set Flutter version code and name
// def flutterVersionCode = localProperties.getProperty('flutter.versionCode') ?: '1'
// def flutterVersionName = localProperties.getProperty('flutter.versionName') ?: '1.0'


extensions.configure<ApplicationExtension> {
    // compileSdkVersion flutter.compileSdkVersion
    namespace = "com.elize.app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "28.2.13676358"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        // sourceCompatibility = JavaVersion.VERSION_1_8
        // targetCompatibility = JavaVersion.VERSION_1_8
    }

    // sourceSets {
    //     main.java.srcDirs += 'src/main/kotlin'
    // }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.elize.app"
        // You can update the following values to match your application needs.
        // For more information, see: https://docs.flutter.dev/deployment/android#reviewing-the-gradle-build-configuration.
        minSdk = flutter.minSdkVersion
        // targetSdkVersion flutter.targetSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        multiDexEnabled = true
    }

    //signingConfigs {
    //    create("release") {
    //        keyAlias = keystoreProperties["keyAlias"] as String
    //        keyPassword = keystoreProperties["keyPassword"] as String
    //        storeFile = keystoreProperties["storeFile"]?.let { file(it) }
    //        storePassword = keystoreProperties["storePassword"] as String
    //    }
    //}
    val releaseSigningKeys = listOf("storeFile", "keyAlias", "keyPassword", "storePassword")
    val hasReleaseSigning = releaseSigningKeys.all { !keystoreProperties.getProperty(it).isNullOrBlank() }

    if (keystorePropertiesFile.exists() && !hasReleaseSigning) {
        throw GradleException("android/key.properties must define storeFile, keyAlias, keyPassword, and storePassword")
    }

    if (hasReleaseSigning) {
        signingConfigs {
            create("release") {
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
                storeFile = file(keystoreProperties.getProperty("storeFile"))
                storePassword = keystoreProperties.getProperty("storePassword")
            }
        }
    }

    buildTypes {
        release {
            if (hasReleaseSigning) {
                signingConfig = signingConfigs.getByName("release")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_11
    }
}

flutter {
    source = "../.."
}

dependencies {
    // implementation "org.jetbrains.kotlin:kotlin-stdlib-jdk8:$kotlin_version"
    implementation("androidx.multidex:multidex:2.0.1")

}
