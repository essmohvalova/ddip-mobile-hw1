class ConsoleUI {
    func showMenuList(options: [String]) -> Int {
        for (index, option) in options.enumerated() {
            print("\(index + 1). \(option)")
        }
        
        while true {
            print("Выберите вариант: ", terminator: "")
            if let input = readLine(), let choice = Int(input) {
                if choice >= 1 && choice <= options.count {
                    return choice
                }
            }
            print("Неверный ввод. Попробуйте снова.")
        }
    }
    
    func showCanvas(_ canvas: CanvasUnit) {
        print(canvas.drawCanvas())
    }
    
    func readString(message: String = "Введите строковое значение") -> String {
        print("\(message): ", terminator: "")
        return readLine() ?? ""
    }
    
    func readInt(message: String = "Введите целочисленное значение") -> Int {
        while true {
            print("\(message): ", terminator: "")
            if let input = readLine(), let number = Int(input) {
                return number
            }
            print("Неверный формат числа. Попробуйте снова.")
        }
    }
}