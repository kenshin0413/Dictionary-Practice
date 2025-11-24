//
//  SettingsViewModel.swift
//  MyDictionary
//
//  Created by miyamotokenshin on R 7/11/24.
//

import Foundation

class SettingsViewModel: ObservableObject {
    @Published var settings: [String : Bool] = [
        "通知" : true,
        "ダークモード" : false,
        "サウンド" : true,
        "広告非表示" : false
    ]
    @Published var searchText = ""
    @Published var filter: FilterOption = .all
    var filteredSettings: [String : Bool] {
        let base = filteredByStatus
        if searchText.isEmpty {
            return base
        } else {
            let normalizedSearch = normalize(searchText)
            return base.filter { key, _ in
                normalize(key).contains(normalizedSearch)
            }
        }
    }
    
    var filteredByStatus: [String: Bool] {
           switch filter {
           case .all:
               return settings
           case .on:
               return settings.filter { $0.value == true }
           case .off:
               return settings.filter { $0.value == false }
           }
       }
    
    func delete(at offsets: IndexSet) {
        let keys = filteredSettings.keys.sorted()
            offsets.forEach { index in
                let key = keys[index]
                settings.removeValue(forKey: key)
            }
    }
    
    func normalize(_ text: String) -> String {
           let lower = text.lowercased()
           return lower.applyingTransform(.hiraganaToKatakana, reverse: false)?
                       .applyingTransform(.fullwidthToHalfwidth, reverse: false) ?? lower
       }
}
