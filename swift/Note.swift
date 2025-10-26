class Note<Data: Identifiable>: CanvasUnit {
    var data: Data
    let storage: Storage<Data>
    
    init(data: Data, storage: Storage<Data>) {
        self.data = data
        self.storage = storage
    }
    
    func update(_ newData: Data) {
        storage.remove(data)  // Просто вызываем без _ =
        data = newData
        storage.add(data)
    }
    
    func willRemove() {
        storage.remove(data)  // Просто вызываем без _ =
    }
    
    func drawCanvas() -> String {
        fatalError("Must be implemented by subclass")
    }
}