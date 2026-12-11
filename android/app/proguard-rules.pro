# ProGuard / R8 Rules for DueMate

# 1. Flutter Engine & Wrappers
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.**  { *; }
-dontwarn io.flutter.embedding.**

# 2. Flutter Local Notifications Plugin
-keep class com.dexterous.flutterlocalnotifications.** { *; }
-dontwarn com.dexterous.flutterlocalnotifications.**

# 3. Drift (SQLite) database and models
-keep class * extends com.google.gson.TypeAdapter
-keep class * implements com.google.gson.TypeAdapterFactory
-keepclassmembers class * {
    @com.google.gson.annotations.SerializedName <fields>;
}
-keep class * extends androidx.room.RoomDatabase
-dontwarn androidx.sqlite.db.**
-dontwarn androidx.room.**

# 4. Java Desugaring (coreLibraryDesugaring java.time support)
-keep class j$.time.** { *; }
-dontwarn j$.time.**

# 5. Native methods and reflection
-keepclasseswithmembernames class * {
    native <methods>;
}

-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

