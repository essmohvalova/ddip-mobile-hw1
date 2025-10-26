class NoteApp {
    func run() {
        let console = ConsoleUI()
        let notebook = Notebook()
        let menu = Menu(console: console, notebook: notebook)
        
        menu.start()
    }
}