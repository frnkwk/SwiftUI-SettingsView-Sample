//
//  ContentView.swift
//  SwiftUI-SettingsView-Sample
//
//  Created by Jules on 2024/05/22.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("switch") var switchValue: Bool = false
    @AppStorage("useSystemFontSize") var useSystemFontSize: Bool = true
    @AppStorage("fontSize") var fontSize: Double = 17.0
    @AppStorage("backgroundColor") var colorId: Int = 0

    @State private var showingSettings = false

    var body: some View {
        ZStack {
            // Background Color
            if let colorSetting = ColorSetting.all.first(where: { $0.id == colorId }) {
                colorSetting.color
                    .ignoresSafeArea()
            } else {
                Color(.systemBackground)
                    .ignoresSafeArea()
            }

            VStack(spacing: 20) {
                Text("Switch: " + switchValue.description)
                    .font(useSystemFontSize ? .body : .system(size: fontSize))

                Button("Settings") {
                    showingSettings = true
                }
            }
        }
        .sheet(isPresented: $showingSettings) {
            SettingsView()
        }
    }
}

#Preview {
    ContentView()
}
