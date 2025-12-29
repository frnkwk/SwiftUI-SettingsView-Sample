//
//  FontSizeView.swift
//  SwiftUI-SettingsView-Sample
//
//  Created by 若林大悟 on 2019/09/28.
//  Copyright © 2019 Rakko Inc. All rights reserved.
//

import SwiftUI

struct FontSizeView: View {
    @AppStorage("useSystemFontSize") var useSystemFontSize: Bool = true
    @AppStorage("fontSize") var fontSize: Double = 17.0

    var body: some View {
        List {
            if useSystemFontSize {
                Section {
                    HStack {
                        Spacer()
                        Text("Stay hungry, stay foolish.")
                            .frame(height:88.0)
                        Spacer()
                    }
                }
            } else {
                Section {
                    HStack {
                        Spacer()
                        Text("Stay hungry, stay foolish.")
                            .font(.system(size: CGFloat(fontSize)))
                            .frame(height:88.0)
                        Spacer()
                    }
                }
                Section {
                    Stepper("\(Int(fontSize)) pt", value: $fontSize, in: 9...64)
                }
            }
            Section {
                Toggle(isOn: $useSystemFontSize) {
                    Text("Use System Size")
                }
            }
        }
        .listStyle(GroupedListStyle())
    }
}

struct FontSizeView_Previews: PreviewProvider {
    static var previews: some View {
        FontSizeView()
    }
}
