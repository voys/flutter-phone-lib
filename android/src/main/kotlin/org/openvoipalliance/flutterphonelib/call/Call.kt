package org.openvoipalliance.flutterphonelib.call

import org.openvoipalliance.androidphoneintegration.call.Call
import org.openvoipalliance.voiplib.model.AudioStats
import org.openvoipalliance.flutterphonelib.contacts.toMap

fun Call.toMap() = mapOf(
        "remoteNumber" to remoteNumber,
        "displayName" to displayName,
        "state" to state.toString(),
        "direction" to direction.toString(),
        "duration" to duration,
        "isOnHold" to isOnHold,
        "uuid" to uuid,
        "mos" to mos,
        "currentMos" to currentMos,
        "audioStats" to audioStats?.toMap(),
        "contact" to contact?.toMap(),
        "remotePartyHeading" to remotePartyHeading,
        "remotePartySubheading" to remotePartySubheading,
        "prettyDuration" to prettyDuration,
        "callId" to callId,
        "reason" to reason,
)

private fun AudioStats.toMap() = mapOf(
        "incomingLossRate" to incomingLossRate,
        "incomingLateRate" to incomingLateRate,
        "outgoingLossRate" to outgoingLossRate,
        "roundTripDelay" to roundTripDelay,
)
