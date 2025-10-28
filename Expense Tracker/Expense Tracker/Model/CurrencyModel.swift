//
//  CurrencyModel.swift
//  Expense Tracker
//
//  Created by HarshaHrudhay on 25/07/25.
//

import Foundation

enum Currency : Int, CaseIterable{
    case usd, inr, yen, pounds
    
    
    var title: String {
        switch self {
        case .usd:
            return "USD"
        case .inr:
            return "INR"
        case .yen:
            return "YEN"
        case .pounds:
            return "POUND"
        }
    }
    
    
    // its will show the locale means , based on  the user loccation
    
    var locale: Locale {
        switch self {
            
        case .usd:
            return Locale(identifier: "en_US")
        case .inr:
            return Locale(identifier: "hi_IN")
        case .yen:
            return Locale(identifier: "ja_JP")
        case .pounds:
            return Locale(identifier: "en_GB")
        }
    }
    
    
}

struct ImageButton: Hashable {
    
    var id: Int
    var imageName: String
    var isMatched: Bool = false
    var isShown: Bool = false
}
