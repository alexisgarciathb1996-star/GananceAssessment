//
//  SimulatedDeviceConnectionService.swift
//  GananceAssessment
//
//  Created by Bryan Garcia on 11/12/25.
//

import Foundation

final class SimulatedDeviceConnectionService: DeviceConnectionService {
    
    private let connectionDelay: ClosedRange<UInt64> = 2_000_000_000...3_000_000_000
    
    func connect() async throws {
        let delay = UInt64.random(in: connectionDelay)
        try await Task.sleep(nanoseconds: delay)
        
        if Double.random(in: 0...1) < 0.2 {
            throw DeviceConnectionError.connectionFailed
        }
    }
    
    func fetchHealthData() async throws -> HealthData {
        try await Task.sleep(nanoseconds: 800_000_000)
        
        return HealthData(
            steps: 7342,
            heartRate: 72,
            sleepHours: 7.3
        )
    }
}
