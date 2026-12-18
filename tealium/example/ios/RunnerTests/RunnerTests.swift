import Flutter
import UIKit
import XCTest
import TealiumCore
import TealiumTagManagement
import TealiumCollect
import TealiumRemoteCommands
import TealiumLifecycle
import TealiumVisitorService
@testable import tealium

class RunnerTests: XCTestCase {
    
    var tealiumPlugin: TealiumPlugin!

    override func setUpWithError() throws {
        tealiumPlugin = TealiumPlugin()
    }

    override func tearDownWithError() throws {
        tealiumPlugin.handle(FlutterMethodCall(methodName: "terminateInstance", arguments: nil)) { _ in }
        tealiumPlugin = nil
    }

    func testExample() {
        // If you add code to the Runner application, consider adding tests here.
        // See https://developer.apple.com/documentation/xctest for more information about using XCTest.
    }
    
    // MARK: - Tealium Plugin Tests
    
    func testInitializeSucceeds_WithBasicConfig() {
        let initialized = expectation(description: "initialize result")
        tealiumPlugin.handle(methodCall("initialize", TestData.basicConfig)) { result in
            XCTAssertNil(result)
            initialized.fulfill()
        }
        wait(for: [initialized], timeout: 10)
        XCTAssertNotNil(tealiumPlugin.tealium)
    }
    
    func testInitializeFails_WithInvalidConfig() {
        let initialized = expectation(description: "initialize result")
        tealiumPlugin.handle(methodCall("initialize", TestData.invalidConfig)) { result in
            XCTAssertEqual((result as? FlutterError)?.code, "MISSING_PARAMETER")
            initialized.fulfill()
        }
        wait(for: [initialized], timeout: 1)
        XCTAssertNil(tealiumPlugin.tealium)
    }
    
    func testTealiumConfigFrom_Throws_WhenNoAccountProfileEnvironment() {
        var config = ["account": "testAccount"]
        
        assertThrowsMissingParameter(try tealiumPlugin.tealiumConfig(from: methodCall("initialize", config)))
        
        config = ["account": "testAccount", "profile": "testProfile"]
        
        assertThrowsMissingParameter(try tealiumPlugin.tealiumConfig(from: methodCall("initialize", config)))
    }
    
    func testTealiumConfigFrom_Succeeds_WithExpectedOutput() throws {
        let result = try tealiumPlugin.tealiumConfig(from: methodCall("initialize", TestData.fullConfig))
        let collectors = result.collectors?.map { String(describing: $0) }
        let dispatchers = result.dispatchers?.map { String(describing: $0) }
        
        if case .gdpr? = result.consentPolicy {} else {
            XCTFail("Expected gdpr consent policy")
        }
        XCTAssertFalse(result.consentLoggingEnabled)
        XCTAssertEqual(result.consentExpiry?.time, 30)
        XCTAssertEqual(result.consentExpiry?.unit, .days)
        XCTAssertEqual(result.existingVisitorId, "someCustomVisitorId")
        XCTAssertEqual(collectors, ["AppDataModule", "ConnectivityModule", "DeviceDataModule", "LifecycleModule", "VisitorServiceModule"])
        XCTAssertEqual(dispatchers, ["TagManagementModule", "CollectModule", "RemoteCommandsModule"])
        XCTAssertFalse(result.shouldUseRemotePublishSettings)
        XCTAssertFalse(result.qrTraceEnabled)
        XCTAssertFalse(result.deepLinkTrackingEnabled)
        XCTAssertFalse(result.lifecycleAutoTrackingEnabled)
        XCTAssertFalse(result.memoryReportingEnabled)
        XCTAssertEqual(result.logLevel, .info)
        XCTAssertEqual(result.overrideCollectURL, "https://override.collect.url")
        XCTAssertEqual(result.overrideCollectProfile, "qa")
        XCTAssertEqual(result.overrideCollectBatchURL, "https://override.batch.url")
        XCTAssertEqual(result.tagManagementOverrideURL, "https://override.tm.url")
        XCTAssertEqual(result.publishSettingsURL, "https://override.libsettings.url")
        XCTAssertTrue(result.remoteAPIEnabled ?? false)
    }
    
    func testConsentPolicyFrom_ReturnsNil() {
        let result = tealiumPlugin.consentPolicyFrom("invalidValue")
        
        XCTAssertNil(result)
    }
    
    func testExpiryFrom_ReturnsExpectedValues() {
        let expiries = ["phoeva", "forever", "untilRestart", "session"]
        let expected = ["session", "forever", "untilRestart", "session"]
        
        expiries.enumerated().forEach {
            let result = tealiumPlugin.expiryFrom($0.element)
            XCTAssertEqual(result.description, expected[$0.offset])
        }
    }
    
    func testDispatchFrom_ReturnsTealiumEvent_WhenNoTypeProvided() throws {
        let dispatch: [String: Any] = ["eventName": "someEvent", "dataLayer": ["foo": "bar"]]
        
        let result = try tealiumPlugin.dispatchFrom(methodCall("track", dispatch))
        
        XCTAssertTrue(result is TealiumEvent, "Wrong return type, should be TealiumEvent")
    }
    
    func testDispatchFrom_ReturnsTealiumView() throws {
        let dispatch: [String: Any] = ["type": "view", "viewName": "someView", "dataLayer": ["foo": "bar"]]
        
        let result = try tealiumPlugin.dispatchFrom(methodCall("track", dispatch))
        
        XCTAssertTrue(result is TealiumView, "Wrong return type, should be TealiumView")
    }
    
    func testDispatchFrom_Throws_WhenNoEventName() {
        let dispatch = ["type": "event"]
        
        assertThrowsMissingParameter(try tealiumPlugin.dispatchFrom(methodCall("track", dispatch)))
    }
    
    func testDispatchFrom_Throws_WhenNoViewName() {
        let dispatch = ["type": "view"]
        
        assertThrowsMissingParameter(try tealiumPlugin.dispatchFrom(methodCall("track", dispatch)))
    }
    
    func testLogLevelFrom_ReturnsExpectedValues() {
        let logLevels = ["loggie", "dev", "qa", "prod", "silent"]
        let expected = ["error", "info", "debug", "error", "silent"]
        
        logLevels.enumerated().forEach {
            let result = tealiumPlugin.logLevelFrom($0.element)
            XCTAssertEqual(result.description.lowercased(), expected[$0.offset])
        }
    }
    
    func testRemoteAPIEnabled_WhenRemoteCommandsDispatcherNotPresent() throws {
        let config = ["account": "testAccount", "profile": "testProfile", "environment": "testEnvironment", "dispatchers": ["Collect", "TagManagement"]] as [String : Any]
        
        let result = try tealiumPlugin.tealiumConfig(from: methodCall("initialize", config))
        
        XCTAssertNil(result.remoteAPIEnabled) // Should be nil when RemoteCommands not present (default behavior)
    }
    
    func testRemoteAPIEnabled_WhenRemoteCommandsDispatcherPresent() throws {
        let config = ["account": "testAccount", "profile": "testProfile", "environment": "testEnvironment", "dispatchers": ["Collect", "TagManagement", "RemoteCommands"]] as [String : Any]
        
        let result = try tealiumPlugin.tealiumConfig(from: methodCall("initialize", config))
        
        XCTAssertTrue(result.remoteAPIEnabled ?? false) // Should be true when RemoteCommands is present
    }

    // MARK: - Helpers

    private func methodCall(_ method: String, _ arguments: [String: Any]) -> FlutterMethodCall {
        FlutterMethodCall(methodName: method, arguments: arguments)
    }

    private func assertThrowsMissingParameter<T>(_ expression: @autoclosure () throws -> T,
                                                 file: StaticString = #filePath,
                                                 line: UInt = #line) {
        XCTAssertThrowsError(try expression(), file: file, line: line) { error in
            XCTAssertEqual((error as? TealiumError)?.code, "MISSING_PARAMETER", file: file, line: line)
        }
    }

}

// MARK: - Test Data

fileprivate struct TestData {
    
    static var invalidConfig: [String: Any] { ["account": "testAccount", "profile": "testProfile"] }
    
    static var basicConfig: [String: Any] {
        ["account": "testAccount", "profile": "testProfile", "environment": "testEnvironment", "collectors": ["AppData", "Connectivity", "Device", "Lifecycle"], "dispatchers": ["Collect"]]
    }
    
    static var fullConfig: [String: Any] {
        ["account": "testAccount", "profile": "testProfile", "environment": "testEnvironment", "dataSource": "abc123", "collectors": ["AppData", "Connectivity", "DeviceData", "Lifecycle"], "dispatchers": ["Collect", "TagManagement", "RemoteCommands"], "consentPolicy": "gdpr", "consentLoggingEnabled": false, "consentExpiry": ["time": 30, "unit": "days"], "customVisitorId": "someCustomVisitorId", "lifecycleAutotrackingEnabled": false, "useRemoteLibrarySettings": false, "logLevel": "dev", "overrideCollectURL": "https://override.collect.url", "overrideCollectProfile": "qa", "overrideTagManagementURL": "https://override.tm.url", "overrideCollectBatchURL": "https://override.batch.url", "overrideLibrarySettingsURL": "https://override.libsettings.url", "qrTraceEnabled": false, "deepLinkTrackingEnabled": false, "memoryReportingEnabled": false, "visitorServiceEnabled": true]
    }
    
}

// MARK: - Extensions

extension Expiry: @retroactive CustomStringConvertible {
    public var description: String {
        switch self {
        case .forever:
            return "forever"
        case .untilRestart:
            return "untilRestart"
        case .session:
            return "session"
        default:
            return "invalid"
        }
    }
}
