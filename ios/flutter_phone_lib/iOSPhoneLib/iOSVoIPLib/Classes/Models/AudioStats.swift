import Foundation

/// What `Quality` condenses into one rating, kept apart so the audio the user hears can be told
/// from the audio the other party hears.
public struct AudioStats: Equatable {
    /// The percentage of incoming audio packets that were lost, since the last report.
    public let incomingLossRate: Float

    /// The percentage of incoming audio packets that arrived too late to be played, since the last report.
    public let incomingLateRate: Float

    /// The percentage of outgoing audio packets that the other side reported lost, since its last report.
    public let outgoingLossRate: Float

    /// The round trip delay in seconds.
    public let roundTripDelay: Float
}
