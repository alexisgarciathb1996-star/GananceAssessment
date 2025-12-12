//
//  MockCache.swift
//  GananceAssessmentTests
//
//  Created by Bryan Garcia on 12/12/25.
//

import XCTest
import Combine
@testable import GananceAssessment

class MockCache: HealthDataCache {
    
    var dataToReturn: HealthData?
    var dateToReturn: Date?
    
    var savedData: HealthData?
    var shouldFailSave = false
    
    func clear() {
        savedData = nil
        dataToReturn = nil
        dateToReturn = nil
    }
    
    func load() -> (data: HealthData, date: Date)? {
        if let data = dataToReturn, let date = dateToReturn {
            return (data, date)
        }
        return nil
    }
    
    func save(_ data: HealthData, date: Date) throws {
        if shouldFailSave {
            throw NSError(domain: "test", code: 3, userInfo: [NSLocalizedDescriptionKey: "Save failed"])
        }
        savedData = data
    }
}
