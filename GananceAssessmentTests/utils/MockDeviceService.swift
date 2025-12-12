//
//  MockDeviceService.swift
//  GananceAssessmentTests
//
//  Created by Bryan Garcia on 12/12/25.
//

import XCTest
import Combine
@testable import GananceAssessment

class MockDeviceService: DeviceConnectionService {
    var shouldFailConnect = false
    var shouldFailFetch = false
    var mockHealthData = HealthData(steps: 0, heartRate: 0, sleepHours: 0)
    
    func connect() async throws {
        if shouldFailConnect {
            throw NSError(domain: "test", code: 1, userInfo: [NSLocalizedDescriptionKey: "Connection failed"])
        }
    }
    
    func fetchHealthData() async throws -> HealthData {
        if shouldFailFetch {
            throw NSError(domain: "test", code: 2, userInfo: [NSLocalizedDescriptionKey: "Fetch failed"])
        }
        return mockHealthData
    }
}
