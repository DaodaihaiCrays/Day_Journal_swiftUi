//
//  ContentView.swift
//  Day Journal
//
//  Created by DaiDaiHai on 26/1/26.
//

import SwiftUI
import SwiftData

struct JournalEntriesListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var journalEntries: [JournalEntry]
    
    @State private var showCreateView: Bool = false
    @State private var searchText: String = ""
    
    var body: some View {
        NavigationStack {
            List(searchResults) { item in
                NavigationLink(destination:
                    EditJournalEntryView(editJournalEntry: item)
                ) {
                    JournalEntryRowView(
                        rowJournalEntry: item
                    )
                }
            }
            .navigationTitle("\(journalEntries.count) Jounal Entries")
            .toolbar {
                Button(action: {

                    showCreateView = true
                }) {
                    Label(
                        "Add Item", systemImage: "plus"
                    )
                }
            }
            .sheet(isPresented: $showCreateView, content: {
                CreateJournalEntryView()
            })
        }
        .searchable(text: $searchText)
       
    }
    
    var searchResults: [JournalEntry] {
        if searchText.isEmpty {
            return journalEntries
        } else {
            return journalEntries.filter {
                $0.title.contains(searchText) || $0.text.contains(searchText)
            }
        }
    }
}

#Preview {
    JournalEntriesListView()
}
