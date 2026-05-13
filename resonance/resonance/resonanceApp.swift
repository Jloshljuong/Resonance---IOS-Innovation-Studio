//
//  resonanceApp.swift
//  resonance
//
//  Created by Nhu An Le on 13/5/2026.
//

import SwiftUI

@main
struct resonanceApp: App {
    @StateObject private var viewModel = AppViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}
