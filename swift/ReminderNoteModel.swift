struct ReminderNoteModel: Identifiable {
    let id: String
    var text: String
    var isCompleted: Bool = false
}