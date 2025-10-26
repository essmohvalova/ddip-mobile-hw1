import Foundation

class Menu {
    private let console: ConsoleUI
    private let notebook: Notebook
    
    private enum State {
        case home
        case textNote
        case reminderNote
        case newTextNote
        case newReminderNote
    }
    
    private var currentState: State = .home
    private var selectedNoteIndex: Int = -1
    
    init(console: ConsoleUI, notebook: Notebook) {
        self.console = console
        self.notebook = notebook
    }
    
    func start() {
        print("🚀 Добро пожаловать в приложение Заметки!")
        while true {
            switch currentState {
            case .home:
                showHome()
            case .textNote:
                showTextNoteMenu()
            case .reminderNote:
                showReminderNoteMenu()
            case .newTextNote:
                createNewTextNote()
            case .newReminderNote:
                createNewReminderNote()
            }
        }
    }
    
    private func showHome() {
        console.showCanvas(notebook)
        
        let options = [
            "Просмотреть заметку",
            "Добавить текстовую заметку", 
            "Добавить заметку-напоминание",
            "Удалить заметку",
            "Выйти"
        ]
        
        switch console.showMenuList(options: options) {
        case 1:
            selectNote()
        case 2:
            currentState = .newTextNote
        case 3:
            currentState = .newReminderNote
        case 4:
            deleteNote()
        case 5:
            exitApp()
        default:
            break
        }
    }
    
    private func showTextNoteMenu() {
        guard let note = notebook.getNoteAt(selectedNoteIndex) as? TextNote else {
            currentState = .home
            return
        }
        
        console.showCanvas(note)
        
        let options = [
            "Редактировать название",
            "Редактировать текст",
            "Назад"
        ]
        
        switch console.showMenuList(options: options) {
        case 1:
            editTextNoteName(note)
        case 2:
            editTextNoteText(note)
        case 3:
            currentState = .home
        default:
            break
        }
    }
    
    private func showReminderNoteMenu() {
        guard let note = notebook.getNoteAt(selectedNoteIndex) as? ReminderNote else {
            currentState = .home
            return
        }
        
        console.showCanvas(note)
        
        let options = [
            "Редактировать текст", 
            "Изменить статус выполнения",
            "Назад"
        ]
        
        switch console.showMenuList(options: options) {
        case 1:
            editReminderNoteText(note)
        case 2:
            toggleReminderNoteStatus(note)
        case 3:
            currentState = .home
        default:
            break
        }
    }
    
    private func selectNote() {
        if notebook.getNotesCount() == 0 {
            print("❌ Нет заметок для просмотра.")
            return
        }
        
        let noteIndex = console.readInt(message: "Введите номер заметки") - 1
        
        if noteIndex >= 0 && noteIndex < notebook.getNotesCount() {
            selectedNoteIndex = noteIndex
            if let note = notebook.getNoteAt(noteIndex) {
                if note is TextNote {
                    currentState = .textNote
                } else if note is ReminderNote {
                    currentState = .reminderNote
                }
            }
        } else {
            print("❌ Неверный номер заметки.")
        }
    }
    
    private func createNewTextNote() {
        let name = console.readString(message: "Введите название заметки")
        let text = console.readString(message: "Введите текст заметки")
        
        let model = TextNoteModel(id: generateId(), name: name, text: text)
        let storage = Storage<TextNoteModel>()
        let note = TextNote(data: model, storage: storage)
        
        notebook.add(note)
        print("✅ Текстовая заметка создана!")
        currentState = .home
    }
    
    private func createNewReminderNote() {
        let text = console.readString(message: "Введите текст напоминания")
        
        let model = ReminderNoteModel(id: generateId(), text: text, isCompleted: false)
        let storage = Storage<ReminderNoteModel>()
        let note = ReminderNote(data: model, storage: storage)
        
        notebook.add(note)
        print("✅ Напоминание создано!")
        currentState = .home
    }
    
    private func editTextNoteName(_ note: TextNote) {
        let newName = console.readString(message: "Введите новое название")
        let newModel = TextNoteModel(id: note.data.id, name: newName, text: note.data.text)
        note.update(newModel)
        print("✅ Название обновлено!")
    }
    
    private func editTextNoteText(_ note: TextNote) {
        let newText = console.readString(message: "Введите новый текст")
        let newModel = TextNoteModel(id: note.data.id, name: note.data.name, text: newText)
        note.update(newModel)
        print("✅ Текст обновлен!")
    }
    
    private func editReminderNoteText(_ note: ReminderNote) {
        let newText = console.readString(message: "Введите новый текст")
        let newModel = ReminderNoteModel(id: note.data.id, text: newText, isCompleted: note.data.isCompleted)
        note.update(newModel)
        print("✅ Текст напоминания обновлен!")
    }
    
    private func toggleReminderNoteStatus(_ note: ReminderNote) {
        let newModel = ReminderNoteModel(id: note.data.id, text: note.data.text, isCompleted: !note.data.isCompleted)
        note.update(newModel)
        let status = newModel.isCompleted ? "выполнено" : "не выполнено"
        print("✅ Статус изменен на: \(status)")
    }
    
    private func deleteNote() {
        if notebook.getNotesCount() == 0 {
            print("❌ Нет заметок для удаления.")
            return
        }
        
        let noteIndex = console.readInt(message: "Введите номер заметки для удаления") - 1
        
        if noteIndex >= 0 && noteIndex < notebook.getNotesCount() {
            if notebook.remove(at: noteIndex) {
                print("✅ Заметка удалена!")
            } else {
                print("❌ Ошибка при удалении.")
            }
        } else {
            print("❌ Неверный номер заметки.")
        }
    }
    
    private func exitApp() {
        print("👋 До свидания!")
        exit(0)
    }
    
    private func generateId() -> String {
        return "\(Date().timeIntervalSince1970)"
    }
}