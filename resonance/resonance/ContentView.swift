//
//  ContentView.swift
//  resonance
//
//  Created by Nhu An Le on 13/5/2026.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var viewModel: AppViewModel

    var body: some View {
        Group {
            if viewModel.hasCompletedOnboarding {
                ExplorationHomeView()
            } else {
                TasteOnboardingView()
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppViewModel())
}
