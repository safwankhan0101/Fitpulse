////
//  SettingsManager.swift
//  FitPulse
//

import Foundation
import SwiftUI
import Combine


final class SettingsManager: ObservableObject {

    static let shared = SettingsManager()

    @AppStorage("darkMode")
    var darkMode = false

    @AppStorage("soundEnabled")
    var soundEnabled = true

    @AppStorage("metricUnits")
    var metricUnits = true

}
