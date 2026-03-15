//
//  Item.swift
//  finance_tracker
//
//  Created by Harsh Bhanushali on 3/9/25.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
