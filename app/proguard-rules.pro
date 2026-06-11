# Add project specific ProGuard rules here.
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# Preserve line number information for debugging and crash analytics
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# ============================================================================
# ROOM DATABASE - Selective keep rules
# ============================================================================
# Keep Room entity classes and their getters/setters
-keep class * extends androidx.room.RoomDatabase { *; }
-keep @androidx.room.Entity class * { *; }
-keep @androidx.room.Dao class * { *; }

# Keep Dao methods
-keepclasseswithmembers class * {
    @androidx.room.* <methods>;
}

# Keep entities with fields
-keepclassmembers @androidx.room.Entity class * {
    <init>(...);
    <fields>;
}

# ============================================================================
# HILT DEPENDENCY INJECTION - Selective keep rules
# ============================================================================
# Keep Hilt generated classes (factories and providers)
-keep class **_Factory { *; }
-keep class **_Provide* { *; }
-keep class **_ViewModelFactory { *; }

# Keep Hilt annotations and members
-keepclasseswithmembers class * {
    @com.google.dagger.hilt.* <methods>;
}

-keepclasseswithmembers class * {
    @com.google.dagger.hilt.android.* <methods>;
}

-keep class * extends com.google.dagger.hilt.android.HiltAndroidApp { *; }

# Keep @HiltViewModel classes
-keepclasseswithmembers class * {
    @com.google.dagger.hilt.android.lifecycle.HiltViewModel <init>(...);
}

# ============================================================================
# WORKMANAGER - Selective keep rules
# ============================================================================
# Only keep essential WorkManager classes
-keep class androidx.work.Worker { 
    public <init>(...);
    public abstract android.content.Context getApplicationContext();
    public abstract androidx.work.ListenableWorker$Result doWork();
}

-keep class androidx.work.CoroutineWorker { 
    public <init>(...);
    public abstract kotlin.coroutines.Continuation doWork();
}

-keepclasseswithmembers class * {
    @androidx.work.WorkerFactory <methods>;
}

# Keep WorkRequest classes
-keep class * extends androidx.work.WorkRequest { *; }
-keep class androidx.work.OneTimeWorkRequest { *; }
-keep class androidx.work.PeriodicWorkRequest { *; }

# Keep necessary Work classes
-keep class androidx.work.Data { *; }
-keep class androidx.work.Constraints { *; }

# ============================================================================
# KOTLINX SERIALIZATION - Selective keep rules (replaces GSON)
# ============================================================================
-keep class kotlinx.serialization.json.Json { *; }
-keep class * implements kotlinx.serialization.KSerializer { *; }
-keepclassmembers class * {
    @kotlinx.serialization.SerialName <fields>;
}
-keep class * {
    @kotlinx.serialization.Serializable <methods>;
}

# ============================================================================
# TIMBER LOGGING
# ============================================================================
-keep class timber.log.Timber* { *; }
-keepclasseswithmembers class * {
    @timber.log.Timber <methods>;
}

# ============================================================================
# KOTLIN METADATA
# ============================================================================
-keepclassmembers class ** {
    *** Companion;
}
-keep class kotlin.Metadata { *; }

# ============================================================================
# COROUTINES OPTIMIZATION
# ============================================================================
-keep class kotlinx.coroutines.** { *; }
-keep interface kotlinx.coroutines.** { *; }
-keepclasseswithmembers class * {
    @kotlinx.coroutines.* <methods>;
}

# ============================================================================
# GENERAL OPTIMIZATIONS
# ============================================================================
# Remove logging in release builds (optional)
# -assumenosideeffects class timber.log.Timber {
#     public static void d(...);
#     public static void v(...);
# }

# Optimize method calls
-optimizationpasses 5
-allowaccessmodification

# Remove unused code more aggressively
-assumenosideeffects class * {
    public static boolean isLoggable(java.lang.String, int);
}
