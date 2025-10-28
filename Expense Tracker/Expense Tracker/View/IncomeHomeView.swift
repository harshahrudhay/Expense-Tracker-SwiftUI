//
//  IncomeHomeView.swift
//  Expense Tracker
//
//  Created by HarshaHrudhay on 14/07/25.
//

import SwiftUI
import CoreData

struct IncomeHomeView: View {
    
    @State var transactions : [ImageButton] = [ ]
    @State private var showAddTransactionView = false
    @State private var transactionToEdit: Trans?
    @State private var showSettings = false
    @Environment(\.managedObjectContext) var viewContext
    
    @FetchRequest(sortDescriptors: []) var transactionsCoreData: FetchedResults<Trans>
    
    @AppStorage("OrderDescending") var orderDescending = false
    @AppStorage("currency") var currency = Currency.usd
    @AppStorage("filterMinimum") var filterMinimum = 0.0
    
    private var numberFormatter : NumberFormatter {
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .currency
        numberFormatter.locale = currency.locale
        return numberFormatter
    }
    
    private var displayTransactions: [Trans] {
        let sortedTransactions = orderDescending ? transactionsCoreData.sorted(by:{ $0.wrappedDate < $1.wrappedDate})  : transactionsCoreData.sorted(by: { $0.wrappedDate > $1.wrappedDate })
        guard filterMinimum > 0 else {
            return sortedTransactions
            
        }
        let filteredTransactions = sortedTransactions.filter({$0.amount > filterMinimum })
        return filteredTransactions
    }
    
    
    private var expenses: String {
        let sumExpense = transactionsCoreData.filter({ $0.wrappedTransactionType == .expense}).reduce(0, { $0 + $1.amount})
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .currency
        numberFormatter.locale = currency.locale
        return numberFormatter.string(from: sumExpense as NSNumber) ?? "$0.00"
        
    }
    
    private  var income: String {
        
        let sumIncome = transactionsCoreData.filter({ $0.wrappedTransactionType == .income}).reduce(0, { $0 + $1.amount})
        
        
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .currency
        numberFormatter.locale = currency.locale
        return numberFormatter.string(from: sumIncome as NSNumber) ?? "$0.00"
        
    }
    
    
    private var total : String {
        
        let sumExpense = transactionsCoreData.filter({ $0.wrappedTransactionType == .expense}).reduce(0, { $0 + $1.amount})
        let sumIncome = transactionsCoreData.filter({ $0.wrappedTransactionType == .income}).reduce(0, { $0 + $1.amount})
        
        let total = sumIncome - sumExpense
        
        
        
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .currency
        numberFormatter.locale = currency.locale
        return numberFormatter.string(from: total as NSNumber) ?? "$0.00"
        
    }
    
    
    fileprivate func floatbutton() -> some View {
        VStack{
            Spacer()
            NavigationLink {
                AddTransactionView()
            } label: {
                Text("+")
                    .font(.largeTitle)
                    .frame(width: 70, height: 70)
                    .foregroundStyle(Color.white)
                    .padding(.bottom, 7)
                
            }
            .background(Color.primary)
            .clipShape(Circle())
        }
    }
    
    
    
    fileprivate func balanceView() -> some View {
        ZStack{
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.gray)
            VStack (alignment: .leading, spacing: 10){
                HStack{
                    VStack(alignment: .leading){
                        Text("BALANCE")
                            .font(.caption)
                            .foregroundStyle(Color.white)
                        Text("\(total)")
                            .font(.system(size: 30, weight: .light))
                            .foregroundStyle(Color.white)
                    }
                    Spacer()
                    
                }
                .padding(.top)
                
                HStack(spacing: 50){
                    VStack(alignment: .leading){
                        Text("Expense")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(Color.white)
                        Text("\(expenses)")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundStyle(Color.white)
                    }
                    VStack(alignment: .leading){
                        Text("Income")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(Color.white)
                        Text("\(income)")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundStyle(Color.white)
                    }
                }
                Spacer()
            }
            .padding(.horizontal)
        }
        .shadow(color: Color.black.opacity(0.5), radius: 10, x: 0.0, y: 5)
        .frame(height: 150)
        .padding(.horizontal)
    }
    
    var body: some View {
        
        
        
        NavigationStack{
            ZStack {
                
                VStack{
                    
                    balanceView()
//                    ForEach(transactionsCoreData) { transaction in
//                        Button(action: {
//                            self.transactions.append(ImageButton(id: 2367, imageName: transaction.title ?? "", isMatched: true, isShown: true))
//                        }, label: {
//                            Text(transaction.title ?? "")
//                        })
//                        
//                    }
                    
//                    ForEach(transactions,id: \.self) { transaction in
//                        /*@START_MENU_TOKEN@*/Text(transaction.imageName)/*@END_MENU_TOKEN@*/
//                    }
                    
//                    List{
//                        ForEach(displayTransactions) { transaction in
//                            Button(action: {
//                                transactionToEdit = transaction
//                                for (transactionsCoreData) { transaction in
//                                    
//                                }
//                                
//                            }, label: {
//                                TransactionView(transaction: transaction)
//                                    .foregroundStyle(Color.black)
//                            })
//                        }
//                        
//                        .onDelete(perform: delete)
//                        
//                    }
//                    .scrollContentBackground(.hidden)
                    
                    List{
                        ForEach(displayTransactions) { transaction in
                            Button(action: {
                                transactionToEdit = transaction
                            }, label: {
                                TransactionView(transaction: transaction)
                                    .foregroundStyle(Color.black)
                            })
                        }
                        
                        .onDelete(perform: delete)
                        
                    }
                    .scrollContentBackground(.hidden)

                    
                    
                }
                floatbutton()
            }
            .navigationTitle("Income")
            .navigationDestination(item: $transactionToEdit, destination: { transactionToEdit in
                AddTransactionView( transactionToEdit: transactionToEdit)
            })
            
            .navigationDestination(isPresented: $showAddTransactionView, destination: {
                AddTransactionView()
            })
            
            .sheet(isPresented: $showSettings, content: {
                SettingsView()
            })
            
            
            
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        showSettings = true
                    }, label: {
                        Image(systemName: "gearshape.fill")
                            .foregroundStyle(Color.black)
                    })
                } 
            }
            
        }.onAppear(){
            
        }
    }
    
    private func delete(at offsets: IndexSet) {
            for index in offsets {
                let transactionToDelete = transactionsCoreData[index]
                viewContext.delete(transactionToDelete)
            }

            
            do {
                try viewContext.save()
            } catch {
                print(" Failed to save context after deletion: \(error.localizedDescription)")
            }
        }
    
}

#Preview {
    let datamanager = DataManager.sharedPreview
    return IncomeHomeView().environment(\.managedObjectContext, datamanager.container.viewContext)
}


