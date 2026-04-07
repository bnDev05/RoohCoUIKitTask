//
//  CoreDataManager.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit
import CoreData

class CoreDataManager {
    static let shared = CoreDataManager()
    private let persistentContainer: NSPersistentContainer
    
    private init() {
        persistentContainer = NSPersistentContainer(name: "TestApp")
        persistentContainer.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Failed to load Core Data stack: \(error)")
            }
        }
    }
    
    var context: NSManagedObjectContext {
        return persistentContainer.viewContext
    }
    
    func createShare(name: String, price: Int, amount: Int, percentage: Double, image: Int) {
        let share = Share(context: context)
        share.name = name
        share.price = Int64(price)
        share.amount = Int64(amount)
        share.percentage = percentage
        share.image = Int64(image)
        print("share created")
        saveContext()
    }
    
    func fetchAllShares() -> [Share] {
        let fetchRequest: NSFetchRequest<Share> = Share.fetchRequest()
        
        do {
            return try context.fetch(fetchRequest)
        } catch {
            print("Failed to fetch shares: \(error)")
            return []
        }
    }
    
    func sortByName(to text: String) -> [Share] {
        let fetchRequest: NSFetchRequest<Share> = Share.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "name CONTAINS[cd] %@", text)
        
        do {
            return try context.fetch(fetchRequest)
        } catch {
            print("Failed to sort shares by name: \(error)")
            return []
        }
    }
    
    func updateShare(_ share: Share, name: String?, price: Int?, amount: Int?, percentage: Double?, image: Int?) {
        if let name = name { share.name = name }
        if let price = price { share.price = Int64(price) }
        if let amount = amount { share.amount = Int64(amount) }
        if let percentage = percentage { share.percentage = percentage }
        if let image = image { share.image = Int64(image) }
        
        saveContext()
    }
    
    func deleteShare(_ share: Share) {
        context.delete(share)
        saveContext()
    }
    
    func deleteAllShares() {
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = Share.fetchRequest()
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)

        do {
            try context.execute(deleteRequest)
            try context.save()
        } catch {
            print("Failed to delete all shares: \(error)")
        }
    }

    
    private func saveContext() {
        do {
            try context.save()
        } catch {
            print("Failed to save context: \(error)")
        }
    }
}
