//
//  AddTransactionView.swift
//  Expense Tracker
//
//  Created by HarshaHrudhay on 18/07/25.
//

import SwiftUI
import CoreData

struct AddTransactionView: View {
    
    
    
    @State private var amount: Double = 0.0
    @State private var transactionTitle = ""
    @State private var selectedTransactionType: TransactionType = .income
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    
    @State private var showAlert: Bool = false
   // @Binding var transactions: [Transaction]
    var transactionToEdit : Trans?
    @Environment(\.dismiss) var dismiss
    @Environment(\.managedObjectContext) var viewContext
    @AppStorage("currency") var currency : Currency = .usd
    
    var numberFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = currency.locale
        return formatter
    }		
    
    var body: some View {
        
        VStack{
            TextField("0.00", value: $amount, formatter: numberFormatter)
                .font(.system(size: 50, weight: .thin))
                .multilineTextAlignment(.center)
                .keyboardType(.numberPad)
            
            Rectangle()
            
                .fill(Color(UIColor.lightGray))
                .frame(height: 0.5)
                .padding(.horizontal, 30)
            Picker("Choose Transaction Type", selection: $selectedTransactionType) {
                ForEach(TransactionType.allCases) { transactionType in
                    Text(transactionType.title)
                        .tag(transactionType)
                }
                
            }.pickerStyle(.palette)
            
            
            TextField("Title", text: $transactionTitle)
                .font(.system(size: 15))
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal, 30)
                .padding(.top)
            
            Button(action: {
                    guard transactionTitle.count >= 2 else {
                    alertTitle = "Invalid Title"
                    alertMessage = " first Title should be atleast 2 characters"
                    showAlert = true
                    return
                }
                
               // let transaction = Transaction(title: transactionTitle, type: selectedTransactionType, amount: amount, date: Date())
                
                if let transactionToEdit = transactionToEdit {
                    transactionToEdit.title = transactionTitle
                    transactionToEdit.amount = amount
                    transactionToEdit.type = Int16(selectedTransactionType.rawValue)
                    transactionToEdit.date = transactionToEdit.wrappedDate
                    do{
                        try viewContext.save()
                    }catch{
                        alertTitle = "Something Went Wrong "
                        alertMessage = "cannot update this transaaction Right now"
                        showAlert = true
                    }
/*                    guard let indexOfTransaction = transactions.firstIndex(where: { $0.id == transactionToEdit.id})

                    else {
                        alertTitle = "Something went wrong"
                        alertMessage = "Cannot update this transaction right now"
                        showAlert = true
                        return
                    }
                    transactions[indexOfTransaction] = transaction
 */
                } else {
                    let transaction = Trans(context: viewContext)
                    transaction.id =  UUID()
                    transaction.title = transactionTitle
                    transaction.type = Int16(selectedTransactionType.rawValue)
                    transaction.amount = amount
                    transaction.date = Date()
                    do{
                        try viewContext.save()
                    } catch {
                        alertTitle = "Invalid Title"
                        alertMessage = "Could not save the transaction: \(error.localizedDescription)"
                        showAlert = true
                        return
                    }
                    
                }
                
                dismiss()
                
            }, label: {
                Text(transactionToEdit == nil ? "Create": "Update")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(Color.white)
                    .frame(height: 40)
                    .frame(maxWidth: .infinity)
                    .background(Color.gray)
                    .clipShape(RoundedRectangle(cornerRadius: 50))
                
                
            })
            .padding(.top)
            .padding(.horizontal, 30)
            
            
            Spacer()
        }
        
        .onAppear(perform: {
            if let transactionToEdit = transactionToEdit {
                amount = transactionToEdit.amount
                transactionTitle = transactionToEdit.wrappedTitle
                selectedTransactionType = transactionToEdit.wrappedTransactionType
            }
        })
        
        .padding(.top)
        
        .alert(alertTitle, isPresented: $showAlert) {
            Button(action: {
                
            }, label: {
                Text("Ok")
            })
            
        } message: {
            Text(alertMessage)
        }
        
    }
}

#Preview {
    let datamanager = DataManager.sharedPreview
    return AddTransactionView().environment(\.managedObjectContext, datamanager.container.viewContext)
}
