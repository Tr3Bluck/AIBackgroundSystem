# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# signAndroidApp and signBaseModule task properties, as defined in the
# build.gradle files in the SDK.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}

# Uncomment this to preserve the line number information for
# debugging stack traces.
#-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile

# Keep Room database classes
-keep class com.aibackground.data.database.** { *; }
-keep interface com.aibackground.data.database.** { *; }

# Keep Hilt generated classes
-keep class **_Factory { *; }
-keep class **_Provide* { *; }
-keep class **_ViewModelFactory { *; }
-keepclasseswithmembers class * {
    @com.google.dagger.hilt.* <methods>;
}

# Keep WorkManager
-keep class androidx.work.** { *; }
-keep interface androidx.work.** { *; }

# Keep Gson
-keep class com.google.gson.** { *; }
-keepclassmembers,allowobfuscation class * {
  @com.google.gson.annotations.SerializedName <fields>;
}

# Keep Timber
-keep class timber.log.Timber* { *; }

# Keep Kotlin metadata
-keepclassmembers class ** {
    *** Companion;
}
-keep class kotlin.Metadata { *; }
