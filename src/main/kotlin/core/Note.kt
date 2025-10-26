abstract class Note<Data : Identifiable>(
    var data: Data,
    private val storage: Storage<Data>)
    : CanvasUnit() {

    fun update(newData: Data) {
        storage.remove(data)
        data = newData
        storage.add(data)
    }
    open fun willRemove() {
        storage.remove(data)
    }
    abstract override fun drawCanvas(): String
}