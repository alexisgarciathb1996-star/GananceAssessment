//
//  HealthData.swift
//  GananceAssessment
//
//  Created by Bryan Garcia on 11/12/25.
//

import Foundation

struct HealthData: Codable, Equatable {
    let steps: Int
    let heartRate: Int
    let sleepHours: Double
}
