//
//  DataManager.swift
//  Expense Tracker
//
//  Created by HarshaHrudhay on 26/07/25.
//

import Foundation
import CoreData

// here the tutor automatically craeted a code here its working for the code data hthat will store the taransaction code tasks indexes into one container

class DataManager {
    let container = NSPersistentContainer(name: "IncomeModel")
    
    static let shared = DataManager()
    
    static var sharedPreview : DataManager = {
        
        let manager = DataManager(inMemory: true)
        let transaction = Trans(context: manager.container.viewContext)
        transaction.title = "Lunch"
        transaction.amount = 100
        transaction.type = Int16(TransactionType.expense.rawValue)
        transaction.date = Date()
        transaction.id = UUID()
        
        return manager
    }()
    
    
    private init(inMemory: Bool = false) {
        
        
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }
        
       container.loadPersistentStores { storeDescription, error in
            if let error = error {
                print(error.localizedDescription)
            }
               
       }
    }
}

