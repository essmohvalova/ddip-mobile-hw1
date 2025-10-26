class ReminderNote(
    data: ReminderNoteModel,
    storage: Storage<ReminderNoteModel>
) : Note<ReminderNoteModel>(data, storage) {

    override fun drawCanvas(): String {
        val status = if (data.isCompleted) "✅ Выполнено" else "⏳ Ожидает"
        return """
        |🔔 Напоминание
        |────────────────────
        |${data.text}
        |────────────────────
        |Статус: $status
        """.trimMargin()
    }
}