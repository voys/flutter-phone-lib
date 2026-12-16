import XCTest
@testable import iOSPhoneLib

/// Tracked calls are `VoIPLibCall`s, which wrap a linphone call, so only the idle state is covered here.
final class CallsTests: XCTestCase {
    private let factory = PILCallFactory(contacts: Contacts())

    func testCallsStartIdle() {
        let calls = Calls(factory: factory)

        XCTAssertFalse(calls.isInCall)
        XCTAssertFalse(calls.isInTransfer)
        XCTAssertNil(calls.activeVoipLibCall)
        XCTAssertNil(calls.inactiveVoipLibCall)
        XCTAssertNil(calls.activeCall)
        XCTAssertNil(calls.inactiveCall)
        XCTAssertNil(calls.transferSession)
    }

    func testAtMostTwoCallsAreTracked() {
        let calls = Calls(factory: factory)

        XCTAssertEqual(calls.list.maxCalls, 2)
        XCTAssertTrue(calls.list.callArray.isEmpty)
    }

    func testNoCallIsMadeFromNothing() {
        XCTAssertNil(factory.make(voipLibCall: nil))
    }

    func testServicesThatDontNeedThePILAreShared() {
        XCTAssertTrue(di.calls === di.calls)
        XCTAssertTrue(di.contacts === di.contacts)
        XCTAssertTrue(di.callFactory === di.callFactory)
        XCTAssertTrue(di.systemTones === di.systemTones)
        XCTAssertTrue(di.missedCallNotification === di.missedCallNotification)
        XCTAssertTrue(di.voipLib === VoIPLib.shared)
    }
}
