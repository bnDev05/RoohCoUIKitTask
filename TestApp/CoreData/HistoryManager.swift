//
//  HistoryManager.swift
//  TestApp
//
//  Created by Behruz Norov on 07/04/26.
//

import UIKit
import CoreData

class HistoryManager {
    static let shared = HistoryManager()
    private init() {}

    private var context: NSManagedObjectContext {
        return (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    }
    
    func createHistory(date: Date, amount: Int16) {
        let newHistory = History(context: context)
        newHistory.date = date
        newHistory.amount = amount
        
        saveContext()
    }

    func fetchAllHistories() -> [History] {
        let fetchRequest: NSFetchRequest<History> = History.fetchRequest()
        fetchRequest.sortDescriptors = [NSSortDescriptor(key: "date", ascending: false)]
        
        do {
            return try context.fetch(fetchRequest)
        } catch {
            print("❌ Failed to fetch histories:", error)
            return []
        }
    }
    
    func updateHistory(_ history: History, newDate: Date, newAmount: Int16) {
        history.date = newDate
        history.amount = newAmount
        
        saveContext()
    }

    func deleteHistory(_ history: History) {
        context.delete(history)
        saveContext()
    }

    func deleteAllHistories() {
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = History.fetchRequest()
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)

        do {
            try context.execute(deleteRequest)
            saveContext()
        } catch {
            print("❌ Failed to delete all histories:", error)
        }
    }

    private func saveContext() {
        do {
            try context.save()
        } catch {
            print("❌ Failed to save context:", error)
        }
    }
}
