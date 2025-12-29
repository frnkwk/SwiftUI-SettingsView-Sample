//
//  SettingsView.swift
//  SwiftUI-SettingsView-Sample
//
//  Created by 若林大悟 on 2019/09/28.
//  Copyright © 2019 Rakko Inc. All rights reserved.
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) var dismiss
    
    @AppStorage("switch") var switchValue: Bool = false
    @AppStorage("backgroundColor") var colorId: Int = 0

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Toggle(isOn: $switchValue) {
                        Text("Switch")
                    }
                    NavigationLink(destination: FontSizeView().navigationTitle("Font Size")) {
                        HStack {
                            Text("Font Size")
                        }
                    }
                }
                Section(header: Text("Background Color")) {
                    ForEach(ColorSetting.all) { color in
                        Button(action: {
                            colorId = color.id
                        }) {
                            HStack {
                                Text(color.name)
                                    .foregroundColor(.primary)
                                Spacer()
                                if colorId == color.id {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(.blue)
                                }
                            }
                        }
                    }
                }
            }
            .listStyle(GroupedListStyle())
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        dismiss()
                    }
                    .bold()
                }
            }
        }
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}
