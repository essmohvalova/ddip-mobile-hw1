import main.kotlin.notes.TextNoteModel

class TextNote(
    data: TextNoteModel,
    storage: Storage<TextNoteModel>
) : Note<TextNoteModel>(data, storage) {

    override fun drawCanvas(): String {
        return """
        |📝 Текстовая заметка: ${data.name}
        |────────────────────
        |${data.text}
        |────────────────────
        """.trimMargin()
    }
}