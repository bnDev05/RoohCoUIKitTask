//
//  History.swift
//  TestApp
//
//  Created by Behruz Norov on 07/04/26.
//

import Foundation
import CoreData

@objc(History)
public class History: NSManagedObject {

}

extension History {
    
    @nonobjc public class func fetchRequest() -> NSFetchRequest<History> {
        return NSFetchRequest<History>(entityName: "History")
    }
    
    @NSManaged public var date: Date
    @NSManaged public var amount: Int16
}
