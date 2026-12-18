package org.openvoipalliance.voiplib.model

/**
 * What [Quality] condenses into one rating, kept apart so the audio the user hears can be told
 * from the audio the other party hears.
 */
data class AudioStats(

        /**
         * The percentage of incoming audio packets that were lost, since the last report.
         */
        val incomingLossRate: Float,

        /**
         * The percentage of incoming audio packets that arrived too late to be played, since the
         * last report.
         */
        val incomingLateRate: Float,

        /**
         * The percentage of outgoing audio packets that the other side reported lost, since its
         * last report.
         */
        val outgoingLossRate: Float,

        /**
         * The round trip delay in seconds.
         */
        val roundTripDelay: Float,
)
