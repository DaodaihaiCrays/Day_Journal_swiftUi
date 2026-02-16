//
//  JournalEntry.swift
//  Day Journal
//
//  Created by DaiDaiHai on 3/2/26.
//

import Foundation
import SwiftData

@Model
final class JournalEntry: Identifiable {
    var title: String = ""
    var text: String = ""
    var rating: Double = 0
    var date: Date = Date()
    
    init(title: String, text: String, rating: Double, date: Date) {
        self.title = title
        self.text = text
        self.rating = rating
        self.date = date
    }
}

//let journalEntries: [JournalEntry] = [
//    JournalEntry(title: "A Great Gold Day", text: "I found a nice pot of gold, I'm rich I tell ya!!!", rating: 5, date: Date()),
//    JournalEntry(title: "Headache", text: "I woke up with a headache and no memory of how I got there. Gross.", rating: 2, date: Date()),
//]
