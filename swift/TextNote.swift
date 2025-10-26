class TextNote: Note<TextNoteModel> {
    override func drawCanvas() -> String {
        return """
        📝 Текстовая заметка: \(data.name)
        ────────────────────
        \(data.text)
        ────────────────────
        """
    }
}