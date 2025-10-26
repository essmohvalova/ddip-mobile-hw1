class ConsoleUI {

    fun showMenuList(options: List<String>): Int {
        options.forEachIndexed { index, option ->
            println("${index + 1}. $option")
        }

        while (true) {
            print("Выберите вариант: ")
            val input = readlnOrNull()
            val choice = input?.toIntOrNull()

            if (choice != null && choice in 1..options.size) {
                return choice
            }
            println("Неверный ввод. Попробуйте снова.")
        }
    }

    fun showCanvas(canvas: CanvasUnit) {
        println(canvas.drawCanvas())
    }

    fun readString(message: String = "Введите строковое значение"): String {
        print("$message: ")
        return readlnOrNull() ?: ""
    }

    fun readInt(message: String = "Введите целочисленное значение"): Int {
        while (true) {
            print("$message: ")
            val input = readlnOrNull()
            val number = input?.toIntOrNull()

            if (number != null) {
                return number
            }
            println("Неверный формат числа. Попробуйте снова.")
        }
    }
}