class NoteApp {
    fun run() {
        val console = ConsoleUI()
        val notebook = Notebook()
        val menu = Menu(console, notebook)

        menu.start()
    }
}