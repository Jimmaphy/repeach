import Testing
@testable import Repeach

@MainActor
struct QuizResultTests {
    @Test
    func aNewResultContainsNoAnswers() {
        let result = QuizResult()

        #expect(result.totalSubmissions == 0)
        #expect(result.totalCorrectAnswers == 0)
        #expect(result.totalIncorrectAnswers == 0)
    }

    @Test
    func aResultCountsCorrectAndIncorrectAnswers() {
        var result = QuizResult()
        result.add(isCorrect: true)
        result.add(isCorrect: false)
        result.add(isCorrect: true)

        #expect(result.totalSubmissions == 3)
        #expect(result.totalCorrectAnswers == 2)
        #expect(result.totalIncorrectAnswers == 1)
    }
}
