//
//  ContentView.swift
//  MyDictionary
//
//  Created by miyamotokenshin on R 7/11/23.
//

import SwiftUI

struct SettingsView: View {
    @State var settings: [String : Bool] = [
        "通知" : true,
        "ダークモード" : false,
        "サウンド" : true,
        "広告非表示" : false
    ]
    @State var showModal = false
    var body: some View {
        NavigationStack {
            VStack {
                List {
                    ForEach(settings.keys.sorted(), id: \.self) { key in
                        Toggle(key, isOn: Binding(
                            get: { settings[key] ?? false },
                            set: { settings[key] = $0 }
                        ))
                    }
                }
                .sheet(isPresented: $showModal) {
                    AddSetiingsView { newSetting in
                        settings[newSetting] = false
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showModal = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .navigationTitle("設定")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    SettingsView()
}
