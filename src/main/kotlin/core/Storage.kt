class Storage<T: Identifiable> {
    private val items = mutableListOf<T>()

    fun add(item: T) {
        items.add(item)
    }
    fun remove(item: T): Boolean {
        return items.remove(item)
    }
    fun getAll(): List<T> {
        return items.toList()
    }
    fun getById(id: String): T? {
        return items.find { it.id == id }
    }
}