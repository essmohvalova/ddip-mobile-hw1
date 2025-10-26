import main.kotlin.notes.TextNoteModel

class Menu(
    private val console: ConsoleUI,
    private val notebook: Notebook
) {
    private enum class State {
        HOME,
        TEXT_NOTE,
        REMINDER_NOTE,
        NEW_TEXT_NOTE,
        NEW_REMINDER_NOTE
    }

    private var currentState: State = State.HOME
    private var selectedNoteIndex: Int = -1

    fun start() {
        while (true) {
            when (currentState) {
                State.HOME -> showHome()
                State.TEXT_NOTE -> showTextNoteMenu()
                State.REMINDER_NOTE -> showReminderNoteMenu()
                State.NEW_TEXT_NOTE -> createNewTextNote()
                State.NEW_REMINDER_NOTE -> createNewReminderNote()
            }
        }
    }

    private fun showHome() {
        console.showCanvas(notebook)

        val options = listOf(
            "Просмотреть заметку",
            "Добавить текстовую заметку",
            "Добавить заметку-напоминание",
            "Удалить заметку",
            "Выйти"
        )

        when (console.showMenuList(options)) {
            1 -> selectNote()
            2 -> currentState = State.NEW_TEXT_NOTE
            3 -> currentState = State.NEW_REMINDER_NOTE
            4 -> deleteNote()
            5 -> exitApp()
        }
    }

    private fun showTextNoteMenu() {
        val note = notebook.getNoteAt(selectedNoteIndex) as? TextNote
        if (note == null) {
            currentState = State.HOME
            return
        }

        console.showCanvas(note)

        val options = listOf(
            "Редактировать название",
            "Редактировать текст",
            "Назад"
        )

        when (console.showMenuList(options)) {
            1 -> editTextNoteName(note)
            2 -> editTextNoteText(note)
            3 -> currentState = State.HOME
        }
    }

    private fun showReminderNoteMenu() {
        val note = notebook.getNoteAt(selectedNoteIndex) as? ReminderNote
        if (note == null) {
            currentState = State.HOME
            return
        }

        console.showCanvas(note)

        val options = listOf(
            "Редактировать текст",
            "Изменить статус выполнения",
            "Назад"
        )

        when (console.showMenuList(options)) {
            1 -> editReminderNoteText(note)
            2 -> toggleReminderNoteStatus(note)
            3 -> currentState = State.HOME
        }
    }

    private fun selectNote() {
        if (notebook.getNotesCount() == 0) {
            return
        }

        val noteIndex = console.readInt("Введите номер заметки") - 1

        if (noteIndex in 0..<notebook.getNotesCount()) {
            selectedNoteIndex = noteIndex
            val note = notebook.getNoteAt(noteIndex)
            when (note) {
                is TextNote -> currentState = State.TEXT_NOTE
                is ReminderNote -> currentState = State.REMINDER_NOTE
            }
        }
    }

    private fun createNewTextNote() {
        val name = console.readString("Введите название заметки")
        val text = console.readString("Введите текст заметки")

        val note = TextNote(
            TextNoteModel(generateId(), name, text),
            Storage()
        )
        notebook.add(note)

        currentState = State.HOME
    }

    private fun createNewReminderNote() {
        val name = console.readString("Введите название напоминания")
        val text = console.readString("Введите текст напоминания")


        val note = ReminderNote(
            ReminderNoteModel(name, text, false),
            Storage()
        )
        notebook.add(note)

        currentState = State.HOME
    }

    private fun editTextNoteName(note: TextNote) {
        val newName = console.readString("Введите новое название")
        val newModel = note.data.copy(name = newName)
        note.update(newModel)
    }


    private fun editTextNoteText(note: TextNote) {
        val newText = console.readString("Введите новый текст")
        val newModel = note.data.copy(text = newText)

        note.update(newModel)
    }


    private fun editReminderNoteText(note: ReminderNote) {
        val newText = console.readString("Введите новый текст")
        val newModel = note.data.copy(text = newText)
        note.update(newModel)
    }

    private fun toggleReminderNoteStatus(note: ReminderNote) {
        val newModel = note.data.copy(isCompleted = !note.data.isCompleted)
        note.update(newModel)
    }

    private fun deleteNote() {
        if (notebook.getNotesCount() == 0) {
            return
        }

        val noteIndex = console.readInt("Введите номер заметки для удаления") - 1

        if (noteIndex in 0..<notebook.getNotesCount()) {
            notebook.remove(noteIndex)
        }
    }

    private fun exitApp() {
        System.exit(0)
    }

    private fun generateId(): String {
        return System.currentTimeMillis().toString()
    }
}