//
//  SushiRecord.swift
//  SushiScore
//
//  Created by 小島愛実 on 2026/05/12.
//

import Foundation
import SwiftData

@Model
class SushiRecord: Identifiable {
    var score: Int
    var date: Date
    var image: Data
    
    init(score: Int, date: Date, image: Data) {
        self.score = score
        self.date = date
        self.image = image
    }
}
