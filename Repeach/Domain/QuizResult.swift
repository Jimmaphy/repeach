struct QuizResult {
    private(set) var totalSubmissions = 0
    private(set) var totalCorrectAnswers = 0
    
    var totalIncorrectAnswers: Int {
        totalSubmissions - totalCorrectAnswers
    }
    
    mutating func add(isCorrect: Bool) {
        totalSubmissions += 1
        
        if isCorrect {
            totalCorrectAnswers += 1
        }
    }
}
