//
//  HomeScreen.swift
//  GananceAssessment
//
//  Created by Bryan Garcia on 11/12/25.
//

import SwiftUI

struct HomeScreen: View {
    
    @StateObject private var viewModel: DeviceSyncViewModel
    
    init() {
        let deviceService = SimulatedDeviceConnectionService()
        let cache = UserDefaultsHealthDataCache()
        _viewModel = StateObject(
            wrappedValue: DeviceSyncViewModel(
                deviceService: deviceService,
                cache: cache
            )
        )
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                headerSection
                stateSection
                Spacer()
                actionButton
                lastSyncSection
            }
            .padding()
            .navigationTitle("Ganance Wearable")
        }
    }
    
    // MARK: - Sections
    
    private var headerSection: some View {
        VStack(spacing: 8) {
            Text("Simulated Device Sync")
                .font(.title2.bold())
            
            Text("Connect to a simulated wearable and sync health data on real time.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
    }
    
    @ViewBuilder
    private var stateSection: some View {
        switch viewModel.state {
        case .idle:
            idleView
        case .connecting:
            loadingView(title: "Connecting to device…")
        case .syncing:
            loadingView(title: "Syncing health data…")
        case .success:
            if let data = viewModel.healthData {
                successView(data: data)
            } else {
                Text("No health data available.")
                    .foregroundColor(.secondary)
            }
        case .failure(let message):
            errorView(message: message)
        }
    }
    
    private var idleView: some View {
        VStack(spacing: 12) {
            if let data = viewModel.healthData {
                Text("Using previously synced data.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                successView(data: data)
            } else {
                Text("Not connected yet. Tap the button below to start.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
    }
    
    private func loadingView(title: String) -> some View {
        VStack(spacing: 12) {
            ProgressView()
            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
    
    private func successView(data: HealthData) -> some View {
        VStack(spacing: 16) {
            HStack(spacing: 12) {
                metricCard(title: "Steps", value: "\(data.steps)")
                metricCard(title: "Heart Rate", value: "\(data.heartRate) bpm")
            }
            
            HStack(spacing: 12) {
                metricCard(
                    title: "Sleep",
                    value: String(format: "%.1f h", data.sleepHours)
                )
                Spacer()
            }
        }
    }
    
    private func metricCard(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
            Text(value)
                .font(.headline)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray6))
        )
    }
    
    private func errorView(message: String) -> some View {
        VStack(spacing: 12) {
            Text("Something went wrong")
                .font(.headline)
            Text(message)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.red.opacity(0.1))
        )
    }
    
    private var actionButton: some View {
        Button {
            viewModel.connectAndSync()
        } label: {
            Text(buttonTitle(for: viewModel.state))
                .frame(maxWidth: .infinity)
                .padding()
                .background(buttonBackground(for: viewModel.state))
                .foregroundColor(.white)
                .cornerRadius(12)
        }
        .disabled(isButtonDisabled(for: viewModel.state))
    }
    
    @ViewBuilder
    private var lastSyncSection: some View {
        if let lastSync = viewModel.lastSyncDate {
            Text("Last sync: \(lastSync.formatted(date: .abbreviated, time: .shortened))")
                .font(.footnote)
                .foregroundColor(.secondary)
        }
    }
    
    // MARK: - Button helpers
    
    private func buttonTitle(for state: DeviceSyncViewModel.SyncState) -> String {
        switch state {
        case .idle, .success:
            return "Connect & Sync"
        case .connecting, .syncing:
            return "Please wait…"
        case .failure:
            return "Retry"
        }
    }
    
    private func buttonBackground(for state: DeviceSyncViewModel.SyncState) -> Color {
        switch state {
        case .connecting, .syncing:
            return .gray
        case .idle, .success, .failure:
            return .blue
        }
    }
    
    private func isButtonDisabled(for state: DeviceSyncViewModel.SyncState) -> Bool {
        switch state {
        case .connecting, .syncing:
            return true
        case .idle, .success, .failure:
            return false
        }
    }
}

// MARK: - Preview

struct HomeScreen_Previews: PreviewProvider {
    static var previews: some View {
        HomeScreen()
    }
}
