//
//  Share.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import Foundation
import CoreData

@objc(Share)
public class Share: NSManagedObject {

}

extension Share {
    
    @nonobjc public class func fetchRequest() -> NSFetchRequest<Share> {
        return NSFetchRequest<Share>(entityName: "Share")
    }
    
    @NSManaged public var image: Int64
    @NSManaged public var amount: Int64
    @NSManaged public var name: String
    @NSManaged public var percentage: Double
    @NSManaged public var price: Int64
}
