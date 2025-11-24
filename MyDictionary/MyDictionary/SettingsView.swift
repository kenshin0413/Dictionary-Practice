//
//  ContentView.swift
//  MyDictionary
//
//  Created by miyamotokenshin on R 7/11/23.
//

import SwiftUI

struct SettingsView: View {
    @StateObject var vm = SettingsViewModel()
    @State var showModal = false
    var body: some View {
        NavigationStack {
            VStack {
                TextField("検索", text: $vm.searchText)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                
                Picker("並び替え", selection: $vm.filter) {
                    ForEach(FilterOption.allCases, id: \.self) { op in
                        Text(op.rawValue)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                
                List {
                    ForEach(vm.filteredSettings.keys.sorted(), id: \.self) { key in
                        Toggle(key, isOn: Binding(
                            get: { vm.settings[key] ?? false },
                            set: { vm.settings[key] = $0 }
                        ))
                    }
                    .onDelete(perform: vm.delete)
                }
                .sheet(isPresented: $showModal) {
                    AddSetiingsView { newSetting in
                        vm.settings[newSetting] = false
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
