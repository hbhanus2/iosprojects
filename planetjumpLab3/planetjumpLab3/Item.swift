//
//  Item.swift
//  planetjumpLab3
//
//  Created by Harsh Bhanushali on 2/11/25.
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
