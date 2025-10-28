//
//  TransactionView.swift
//  Expense Tracker
//
//  Created by HarshaHrudhay on 14/07/25.
//

import SwiftUI

struct TransactionView: View {
    
    let transaction: Trans
    @AppStorage("currency") var currency : Currency = .usd
    
    var body: some View {
        VStack {
            HStack{
                Spacer()
                Text(transaction.displayDate)
                
                    .font(.system(size: 16))
                Spacer()
            }
            .padding(.vertical, 5)
            .background(Color.gray)
            .clipShape(RoundedRectangle(cornerRadius: 5))
            HStack {
                Image(systemName: transaction.wrappedTransactionType == .income ? "arrow.up.forward" : "arrow.down.forward")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(transaction.wrappedTransactionType == .income ? Color.green : Color.red)
                VStack(alignment: .leading, spacing: 5){
                    HStack {
                        Text(transaction.wrappedTitle)
                            .font(.system(size: 15, weight: .bold))
                        Spacer()
                        Text(String(transaction.display(currency:  currency)))
                                                          
                            .font(.system(size: 15, weight: .bold))
                    }
                    Text("Completed")
                        .font(.system(size: 14))
                }
            }
        }
        .listRowSeparator(.hidden)
    }
}




//#Preview {
//    TransactionView(transaction: Transaction(title: "Petrol", type: .expense, amount: 3200, date: Date())
//    )
//}


