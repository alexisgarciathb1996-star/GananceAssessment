//
//  DeviceSyncViewModel.swift
//  GananceAssessment
//
//  Created by Bryan Garcia on 11/12/25.
//

import Foundation
import Combine

@MainActor final class DeviceSyncViewModel: ObservableObject {
    
    enum SyncState: Equatable {
        case idle
        case connecting
        case syncing
        case success
        case failure(String)
    }
        
    @Published private(set) var state: SyncState = .idle
    @Published private(set) var healthData: HealthData?
    @Published private(set) var lastSyncDate: Date?
        
    private let deviceService: DeviceConnectionService
    private let cache: HealthDataCache
        
    init(
        deviceService: DeviceConnectionService,
        cache: HealthDataCache
    ) {
        self.deviceService = deviceService
        self.cache = cache
        
        loadCachedDataIfAvailable()
    }

    func connectAndSync() {
        Task { [weak self] in
            await self?.performConnectAndSync()
        }
    }
    
    // MARK: - Private Helpers
    
    private func loadCachedDataIfAvailable() {
        if let cached = cache.load() {
            self.healthData = cached.data
            self.lastSyncDate = cached.date
        }
    }
    
    private func performConnectAndSync() async {
        resetErrorStateIfNeeded()
        state = .connecting
        
        do {
            try await deviceService.connect()
            state = .syncing
            
            let data = try await deviceService.fetchHealthData()
            let now = Date()
            
            healthData = data
            lastSyncDate = now
            try cache.save(data, date: now)
            
            state = .success
        } catch {
            setFailureState(with: error)
        }
    }
    
    private func resetErrorStateIfNeeded() {
        if case .failure = state {
            state = .idle
        }
    }
    
    private func setFailureState(with error: Error) {
        state = .failure(error.localizedDescription)
    }
}
