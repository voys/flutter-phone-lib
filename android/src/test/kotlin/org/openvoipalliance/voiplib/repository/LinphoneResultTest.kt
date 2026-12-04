package org.openvoipalliance.voiplib.repository

import io.mockk.verify
import org.junit.After
import org.junit.Test
import org.junit.runner.RunWith
import org.openvoipalliance.androidphoneintegration.clearPilInstance
import org.openvoipalliance.androidphoneintegration.logging.LogLevel
import org.openvoipalliance.androidphoneintegration.mockPil
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [33])
class LinphoneResultTest {
    private val pil = mockPil()

    @After
    fun tearDown() = clearPilInstance()

    @Test
    fun `only a failure is logged`() {
        0.logIfFailed("pause the call")
        (-1).logIfFailed("pause the call")

        verify(exactly = 1) { pil.writeLog(any(), any()) }
        verify { pil.writeLog("LINPHONE: Unable to pause the call, linphone returned -1", LogLevel.ERROR) }
    }
}
