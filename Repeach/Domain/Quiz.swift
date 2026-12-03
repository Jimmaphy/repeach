struct Quiz {
    let studySet: StudySet
    private(set) var currentStudyItemIndex = 0
    private(set) var results = QuizResult()
    
    var isFinished: Bool {
        currentStudyItemIndex >= studySet.items.count
    }
    
    mutating func submit(answer: String) {
        guard !isFinished else { return }
        
        let currentStudyItem = studySet.items[currentStudyItemIndex]
        let result = currentStudyItem.answer == answer
        
        results.add(isCorrect: result)
        currentStudyItemIndex += 1
    }
}
