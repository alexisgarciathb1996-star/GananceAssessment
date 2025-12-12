//
//  DeviceConnectionErrorTests.swift
//  GananceAssessmentTests
//
//  Created by Bryan Garcia on 12/12/25.
//

import XCTest
@testable import GananceAssessment

final class DeviceConnectionErrorTests: XCTestCase {
    
    func test_errorDescription_forConnectionFailed() {
        let error = DeviceConnectionError.connectionFailed
        XCTAssertEqual(error.errorDescription, "Could not connect to the device. Please try again.")
    }
    
    func test_errorDescription_forDataUnavailable() {
        let error = DeviceConnectionError.dataUnavailable
        XCTAssertEqual(error.errorDescription, "The device did not return any data.")
    }
    
    func test_errorDescription_forUnknown() {
        let error = DeviceConnectionError.unknown
        XCTAssertEqual(error.errorDescription, "An unknown error occurred.")
    }
}

