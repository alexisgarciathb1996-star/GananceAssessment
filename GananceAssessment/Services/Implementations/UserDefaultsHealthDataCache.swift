//
//  UserDefaultsHealthDataCache.swift
//  GananceAssessment
//
//  Created by Bryan Garcia on 11/12/25.
//

import Foundation

final class UserDefaultsHealthDataCache: HealthDataCache {
    
    private let dataKey = "ganance.health.cache.data"
    private let dateKey = "ganance.health.cache.date"
    
    private let userDefaults: UserDefaults
    
    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }
    
    func save(_ data: HealthData, date: Date) throws {
        let encoded = try JSONEncoder().encode(data)
        userDefaults.set(encoded, forKey: dataKey)
        userDefaults.set(date.timeIntervalSince1970, forKey: dateKey)
    }
    
    func load() -> (data: HealthData, date: Date)? {
        guard
            let encoded = userDefaults.data(forKey: dataKey),
            let timestamp = userDefaults.object(forKey: dateKey) as? Double,
            let healthData = try? JSONDecoder().decode(HealthData.self, from: encoded)
        else {
            return nil
        }
        
        return (healthData, Date(timeIntervalSince1970: timestamp))
    }
    
    func clear() {
        userDefaults.removeObject(forKey: dataKey)
        userDefaults.removeObject(forKey: dateKey)
    }
}
