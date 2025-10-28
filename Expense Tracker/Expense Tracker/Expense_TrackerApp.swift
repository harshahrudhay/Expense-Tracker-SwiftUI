//
//  Expense_TrackerApp.swift
//  Expense Tracker
//
//  Created by HarshaHrudhay on 28/10/25.
//

import SwiftUI
import CoreData

@main
struct Expense_TrackerApp: App {
    
    let dataManager = DataManager.shared
    
    var body: some Scene {
        
        WindowGroup {
            
            IncomeHomeView()
                .environment(\.managedObjectContext,dataManager.container.viewContext)
        }
    }
}
