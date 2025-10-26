import main.kotlin.notes.TextNoteModel

class Notebook : CanvasUnit() {
    private val textNoteStorage = Storage<TextNoteModel>()
    private val reminderNoteStorage = Storage<ReminderNoteModel>()

    private val notes = mutableListOf<Note<*>>()

    init {
        loadNotesFromStorages()
    }

    private fun loadNotesFromStorages() {
        textNoteStorage.getAll().forEach { model ->
            notes.add(TextNote(model, textNoteStorage))
        }

        reminderNoteStorage.getAll().forEach { model ->
            notes.add(ReminderNote(
                model, reminderNoteStorage
            ))
        }
    }

    fun add(note: Note<*>) {
        notes.add(note)
    }

    fun remove( index: Int): Boolean {
        if (index in notes.indices) {
            val note = notes[index]
            note.willRemove()
            notes.removeAt(index)
            return true
        }
        return false
    }

    override fun drawCanvas(): String {
        if (notes.isEmpty()) {
            return "Записная книжка\n────────────\nНет заметок"
        }

        val builder = StringBuilder()
        builder.append("Записная книжка\n")
        builder.append("────────────\n")

        notes.forEachIndexed { index, note ->
            builder.append("${index + 1}. ")
            when (note) {
                is TextNote -> builder.append("Текстовая: ${note.data.name}")
                is ReminderNote -> {
                    val status = if (note.data.isCompleted) "Выполнено" else "Не выполнено"
                    builder.append("Напоминание: $status")
                }
            }
            builder.append("\n")
        }

        return builder.toString()
    }

    fun getNoteAt(index: Int): Note<*>? {
        return notes.getOrNull(index)
    }

    fun getNotesCount(): Int {
        return notes.size
    }
}