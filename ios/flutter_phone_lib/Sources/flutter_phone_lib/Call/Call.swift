import iOSPhoneLib

internal extension Call {
    func toDictionary() -> Dictionary<String, Any?> {
        [
            "remoteNumber": remoteNumber,
            "displayName": displayName,
            "state": describeAsUpperSnakeCase(state),
            "direction": describeAsUpperSnakeCase(direction),
            "duration": duration,
            "isOnHold": isOnHold,
            "uuid": String(describing: uuid),
            "mos": mos,
            "currentMos": currentMos,
            "audioStats": audioStats?.toDictionary(),
            "contact": contact?.toDictionary(),
            "remotePartyHeading": remotePartyHeading,
            "remotePartySubheading": remotePartySubheading,
            "prettyDuration": prettyDuration,
            "reason" : reason,
            "callId" : callId,
        ]
    }
}

private extension AudioStats {
    func toDictionary() -> Dictionary<String, Any> {
        [
            "incomingLossRate": incomingLossRate,
            "incomingLateRate": incomingLateRate,
            "outgoingLossRate": outgoingLossRate,
            "roundTripDelay": roundTripDelay,
        ]
    }
}
