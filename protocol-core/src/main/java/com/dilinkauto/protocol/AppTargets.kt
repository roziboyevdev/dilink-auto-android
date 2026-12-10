package com.dilinkauto.protocol

/**
 * Cross-module launch targets — the component strings used in `am start`
 * commands to launch one module's MainActivity from another.
 *
 * The phone-side service launches the car app (after installing it via ADB),
 * and the car-side service launches the phone app (after deploying the VD
 * server). Hardcoding these strings in the launching module silently breaks
 * if the target's applicationId changes; collecting them here makes the
 * cross-module contract explicit.
 *
 * DiLinkedOff rebrand: the applicationIds (`app.dilinkedoff.*`) differ from the
 * Kotlin namespaces (`com.dilinkauto.*`), so the components use the fully
 * qualified class name — the `pkg/.MainActivity` shorthand would expand to
 * `app.dilinkedoff.client.MainActivity`, a class that does not exist.
 * Keep [CAR_PACKAGE] / [PHONE_PACKAGE] in sync with `applicationId` in
 * app-server/build.gradle.kts and app-client/build.gradle.kts.
 */
object AppTargets {
    /** Car app's applicationId (app-server). */
    const val CAR_PACKAGE = "app.dilinkedoff.server"

    /** Phone app's applicationId (app-client). */
    const val PHONE_PACKAGE = "app.dilinkedoff.client"

    /** Car app's MainActivity component, launched from the phone after install. */
    const val CAR_MAIN_ACTIVITY = "$CAR_PACKAGE/com.dilinkauto.server.MainActivity"

    /** Phone app's MainActivity component, launched from the car after VD deploy. */
    const val PHONE_MAIN_ACTIVITY = "$PHONE_PACKAGE/com.dilinkauto.client.MainActivity"
}
