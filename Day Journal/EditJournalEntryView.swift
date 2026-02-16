//
//  EditJournalEntryView.swift
//  Day Journal
//
//  Created by DaiDaiHai on 12/2/26.
//

import SwiftUI
import SwiftData

struct EditJournalEntryView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) var dismiss
    
    @State var editJournalEntry: JournalEntry
    @State var editMode: Bool = false
    
    var body: some View {
        if editMode {
            Form {
                TextField("Title", text: $editJournalEntry.title)
                DatePicker("Date", selection: $editJournalEntry.date, displayedComponents: .date)
                Text(String(repeating: "⭐️", count: Int(editJournalEntry.rating)))
                Slider(value: $editJournalEntry.rating, in: 1...5, step: 1)
                TextEditor(text: $editJournalEntry.text)
            }
            .navigationTitle("Edit Mode")
            .toolbar {
                Button("Delete") {
                    modelContext.delete(editJournalEntry)
                    dismiss()
                }
                .foregroundStyle(.red)
                Button("Done") {
                    editMode = false
                }
                .bold()
            }
        } else {
            JournalEntryDetailView(detailJournalEntry: editJournalEntry)
                .toolbar {
                    Button("Edit") {
                        editMode = true
                    }
                }
        }

    }
}

//#Preview {
//    EditJournalEntryView()
//}
