//
//  Settings.swift
//  SwiftUI-SettingsView-Sample
//
//  Created by 若林大悟 on 2019/09/28.
//  Copyright © 2019 Rakko Inc. All rights reserved.
//

import SwiftUI

struct ColorSetting: Identifiable {
    var id: Int
    var name: String
    var color: Color

    static let all: [ColorSetting] = [
        ColorSetting(id: 0, name: "System Background", color: Color(.systemBackground)),
        ColorSetting(id: 1, name: "System Red", color: .red),
        ColorSetting(id: 2, name: "System Green", color: .green),
        ColorSetting(id: 3, name: "System Yellow", color: .yellow),
        ColorSetting(id: 4, name: "System Indigo", color: .indigo)
    ]
}
