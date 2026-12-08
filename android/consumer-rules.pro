# Events are sent to Dart under their class names.
-keepnames class org.openvoipalliance.androidphoneintegration.events.Event$**

# Auth and preferences are stored as JSON under their field names.
-keepclassmembers class org.openvoipalliance.androidphoneintegration.configuration.** {
    <fields>;
}
