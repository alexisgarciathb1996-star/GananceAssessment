//
//  DeviceConnectionService.swift
//  GananceAssessment
//
//  Created by Bryan Garcia on 11/12/25.
//

import Foundation

protocol DeviceConnectionService {
    func connect() async throws
    func fetchHealthData() async throws -> HealthData
}
