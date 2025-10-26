class ReminderNote: Note<ReminderNoteModel> {
    override func drawCanvas() -> String {
        let status = data.isCompleted ? "✅ Выполнено" : "⏳ Ожидает"
        return """
        🔔 Напоминание
        ────────────────────
        \(data.text)
        ────────────────────
        Статус: \(status)
        """
    }
}