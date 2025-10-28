//
//  TransactionTypeModel.swift
//  Expense Tracker
//
//  Created by HarshaHrudhay on 14/07/25.
//

import Foundation

enum TransactionType: Int, CaseIterable, Identifiable{
    
    case income, expense
    
    var id: Self {
        self
    }
    
    var title: String {
        switch self {
        case .income:
            return "Income"
        case .expense:
            return "Expense"
        }
    }
    
}
