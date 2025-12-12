//
//  UserDefaultsHealthDataCacheTests.swift
//  GananceAssessmentTests
//
//  Created by Bryan Garcia on 12/12/25.
//

import XCTest
@testable import GananceAssessment

@MainActor final class UserDefaultsHealthDataCacheTests: XCTestCase {
    
    private var userDefaults: UserDefaults!
    private var cache: UserDefaultsHealthDataCache!
    
    override func setUp() {
        super.setUp()
        userDefaults = UserDefaults(suiteName: "GananceAssessmentTests.Cache")!
        userDefaults.removePersistentDomain(forName: "GananceAssessmentTests.Cache")
        cache = UserDefaultsHealthDataCache(userDefaults: userDefaults)
    }
    
    override func tearDown() {
        userDefaults.removePersistentDomain(forName: "GananceAssessmentTests.Cache")
        userDefaults = nil
        cache = nil
        super.tearDown()
    }
    
    func test_loadReturnsNilWhenNoDataStored() {
        // When
        let loaded = cache.load()
        
        // Then
        XCTAssertNil(loaded, "Expected nil when there is no cached data")
    }
    
    func test_saveAndLoadRoundtrip() throws {
        // Given
        let data = HealthData(steps: 5000, heartRate: 70, sleepHours: 6.5)
        let date = Date()
        
        // When
        try cache.save(data, date: date)
        let loaded = try XCTUnwrap(cache.load(), "Expected cached data after save")
        
        // Then
        XCTAssertEqual(loaded.data, data)
        XCTAssertEqual(
            loaded.date.timeIntervalSince1970,
            date.timeIntervalSince1970,
            accuracy: 0.1
        )
    }
    
    func test_clearRemovesStoredValues() throws {
        // Given
        let data = HealthData(steps: 2000, heartRate: 60, sleepHours: 8.0)
        let date = Date()
        try cache.save(data, date: date)
        XCTAssertNotNil(cache.load(), "Precondition failed: expected cache to contain data")
        
        // When
        cache.clear()
        
        // Then
        XCTAssertNil(cache.load(), "Expected cache to be empty after clear()")
    }
}

