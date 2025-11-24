//
//  AddSetiings.swift
//  MyDictionary
//
//  Created by miyamotokenshin on R 7/11/23.
//

import SwiftUI

struct AddSetiingsView: View {
    @State var newSettings = ""
    @Environment(\.dismiss) var dismiss
    var onAdd: (String) -> Void
    var body: some View {
        NavigationStack {
            VStack {
                TextField("追加する設定項目", text: $newSettings)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                
                Button {
                    guard !newSettings.isEmpty else { return }
                    onAdd(newSettings)
                    dismiss()
                } label: {
                    Text("追加")
                }
                .buttonStyle(.borderedProminent)
            }
            .navigationTitle("設定追加")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    AddSetiingsView { _ in }
}
