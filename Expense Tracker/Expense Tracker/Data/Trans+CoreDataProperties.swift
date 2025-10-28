//
//  Trans+CoreDataProperties.swift
//  Expense Tracker
//
//  Created by HarshaHrudhay on 29/07/25.
//
//

import Foundation
import CoreData

// here its will build automatically using the nsmanaged core data


extension Trans {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Trans> {
        return NSFetchRequest<Trans>(entityName: "Trans")
    }

    @NSManaged public var amount: Double
    @NSManaged public var date: Date?
    @NSManaged public var id: UUID?
    @NSManaged public var title: String?
    @NSManaged public var type: Int16

}

extension Trans : Identifiable {

}


// Extentions  for the re updated title date i  d type and amount


extension Trans {
    
    var wrappedId: UUID {
        return id!
    }
    
    var wrappedTitle: String {
        return title ?? ""
    }
    
    var wrappedDate: Date {
        return date ?? Date()
    }
    
    var wrappedTransactionType: TransactionType {
        return TransactionType(rawValue: Int(type)) ?? .expense
    }
    
    var wrappedAmount: Double {
        return amount
    }
    
    
    var displayDate: String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium
        return dateFormatter.string(from: wrappedDate)
    }
    
    func display(currency: Currency) -> String {
        
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .currency
        numberFormatter.locale = currency.locale
        return numberFormatter.string(from: amount as NSNumber) ?? "0.00"
        
    }
}
