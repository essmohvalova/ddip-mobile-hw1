import Foundation

class Notebook: CanvasUnit {
    private let textNoteStorage = Storage<TextNoteModel>()
    private let reminderNoteStorage = Storage<ReminderNoteModel>()
    private var notes: [any CanvasUnit] = []
    
    init() {
        loadNotesFromStorages()
    }
    
    private func loadNotesFromStorages() {
        textNoteStorage.getAll().forEach { model in
            let note = TextNote(data: model, storage: textNoteStorage)
            notes.append(note)
        }
        
        reminderNoteStorage.getAll().forEach { model in
            let note = ReminderNote(data: model, storage: reminderNoteStorage)
            notes.append(note)
        }
    }
    
    func add(_ note: any CanvasUnit) {
        notes.append(note)
    }
    
func remove(at index: Int) -> Bool {
    guard index >= 0 && index < notes.count else { return false }
    
    // Для TextNote
    if let textNote = notes[index] as? TextNote {
        textNote.willRemove()
    }
    // Для ReminderNote  
    else if let reminderNote = notes[index] as? ReminderNote {
        reminderNote.willRemove()
    }
    
    notes.remove(at: index)
    return true
}
    
    func drawCanvas() -> String {
        if notes.isEmpty {
            return "Записная книжка\n────────────\nНет заметок"
        }
        
        var result = "Записная книжка\n"
        result += "────────────\n"
        
        for (index, note) in notes.enumerated() {
            result += "\(index + 1). "
            if let textNote = note as? TextNote {
                result += "Текстовая: \(textNote.data.name)"
            } else if let reminderNote = note as? ReminderNote {
                let status = reminderNote.data.isCompleted ? "Выполнено" : "Не выполнено"
                result += "Напоминание: \(status)"
            }
            result += "\n"
        }
        
        return result
    }
    
    func getNoteAt(_ index: Int) -> (any CanvasUnit)? {
        guard index >= 0 && index < notes.count else { return nil }
        return notes[index]
    }
    
    func getNotesCount() -> Int {
        return notes.count
    }
}