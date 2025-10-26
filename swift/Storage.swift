class Storage<T: Identifiable> {
    private var items: [T] = []
    
    func add(_ item: T) {
        items.append(item)
    }
    
    func remove(_ item: T) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items.remove(at: index)
        }
    }
    
    func getAll() -> [T] {
        return items
    }
    
    func value(by id: String) -> T? {
        return items.first { $0.id == id }
    }
}