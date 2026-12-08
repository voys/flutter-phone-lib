package org.openvoipalliance.voiplib.repository

import org.openvoipalliance.androidphoneintegration.logWithContext
import org.openvoipalliance.androidphoneintegration.logging.LogLevel

/**
 * Linphone reports most failures as a non-zero return value rather than an exception.
 */
internal fun Int.logIfFailed(action: String) {
    if (this != 0) {
        logWithContext("Unable to $action, linphone returned $this", "LINPHONE", LogLevel.ERROR)
    }
}
