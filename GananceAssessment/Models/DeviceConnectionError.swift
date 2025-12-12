//
//  DeviceConnectionError.swift
//  GananceAssessment
//
//  Created by Bryan Garcia on 11/12/25.
//

import Foundation

enum DeviceConnectionError: Error, LocalizedError {
    case connectionFailed
    case dataUnavailable
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .connectionFailed:
            return "Could not connect to the device. Please try again."
        case .dataUnavailable:
            return "The device did not return any data."
        case .unknown:
            return "An unknown error occurred."
        }
    }
}
