//
//  HealthDataCache.swift
//  GananceAssessment
//
//  Created by Bryan Garcia on 11/12/25.
//

import Foundation

protocol HealthDataCache {
    
    func save(_ data: HealthData, date: Date) throws
    
    func load() -> (data: HealthData, date: Date)?
    
    func clear()
}
