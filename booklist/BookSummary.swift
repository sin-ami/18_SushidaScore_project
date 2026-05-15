//
//  BookSummary.swift
//  booklist
//
//  Created by 小島愛実 on 2026/05/15.
//

import Foundation
import SwiftData

@Model
final class BookSummary {
    @Attribute(.unique) var id: String
    var title: String
    var thumbnail: String?
    
    init(id: String, title: String, thumbnail: String? = nil) {
        self.id = id
        self.title = title
        self.thumbnail = thumbnail
    }
}
