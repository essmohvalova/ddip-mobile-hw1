data class ReminderNoteModel(
    override val id: String,
    var text: String,
    var isCompleted: Boolean = false
) : Identifiable