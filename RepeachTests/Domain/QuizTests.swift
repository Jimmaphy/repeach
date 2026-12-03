import Testing
@testable import Repeach

@MainActor
struct QuizTests {
    @Test
    func aNewQuizStartsAtTheFirstItemWithoutAnswers() {
        let quiz = Quiz(studySet: makeStudySet())

        #expect(quiz.currentStudyItemIndex == 0)
        #expect(quiz.results.totalSubmissions == 0)
        #expect(!quiz.isFinished)
    }

    @Test
    func submittingACorrectAnswerCountsAsCorrect() {
        var quiz = Quiz(studySet: makeStudySet())

        quiz.submit(answer: "Huis")

        #expect(quiz.results.totalSubmissions == 1)
        #expect(quiz.results.totalCorrectAnswers == 1)
        #expect(quiz.results.totalIncorrectAnswers == 0)
    }

    @Test
    func submittingAnIncorrectAnswerCountsAsIncorrect() {
        var quiz = Quiz(studySet: makeStudySet())

        quiz.submit(answer: "Boom")

        #expect(quiz.results.totalSubmissions == 1)
        #expect(quiz.results.totalCorrectAnswers == 0)
        #expect(quiz.results.totalIncorrectAnswers == 1)
    }

    @Test
    func submittingAnAnswerAdvancesToTheNextItemInOrder() {
        var quiz = Quiz(studySet: makeStudySet())

        quiz.submit(answer: "Boom")

        #expect(quiz.currentStudyItemIndex == 1)
        #expect(!quiz.isFinished)

        quiz.submit(answer: "Kat")

        #expect(quiz.results.totalCorrectAnswers == 1)
        #expect(quiz.results.totalIncorrectAnswers == 1)
    }

    @Test
    func answeringEveryItemFinishesTheQuiz() {
        var quiz = Quiz(studySet: makeStudySet())

        quiz.submit(answer: "Huis")
        #expect(!quiz.isFinished)

        quiz.submit(answer: "Kat")
        #expect(quiz.isFinished)
        #expect(quiz.results.totalSubmissions == 2)
        #expect(quiz.results.totalCorrectAnswers == 2)
    }

    @Test
    func aQuizOfAnEmptyStudySetIsFinished() {
        let quiz = Quiz(studySet: StudySet(name: "Empty"))

        #expect(quiz.isFinished)
        #expect(quiz.results.totalSubmissions == 0)
    }

    @Test
    func submittingAnAnswerToAnEmptyQuizDoesNothing() {
        var quiz = Quiz(studySet: StudySet(name: "Empty"))

        quiz.submit(answer: "Huis")

        #expect(quiz.isFinished)
        #expect(quiz.currentStudyItemIndex == 0)
        #expect(quiz.results.totalSubmissions == 0)
    }

    @Test
    func submittingAnAnswerAfterFinishingDoesNotChangeTheResult() {
        var quiz = Quiz(studySet: makeStudySet())
        quiz.submit(answer: "Huis")
        quiz.submit(answer: "Boom")

        quiz.submit(answer: "Kat")

        #expect(quiz.isFinished)
        #expect(quiz.currentStudyItemIndex == 2)
        #expect(quiz.results.totalSubmissions == 2)
        #expect(quiz.results.totalCorrectAnswers == 1)
        #expect(quiz.results.totalIncorrectAnswers == 1)
    }

    @Test
    func changingTheOriginalStudySetDoesNotChangeAnActiveQuiz() {
        var studySet = makeStudySet()
        var quiz = Quiz(studySet: studySet)

        studySet.add(StudyItem(question: "Chien", answer: "Hond"))
        quiz.submit(answer: "Huis")
        quiz.submit(answer: "Kat")

        #expect(quiz.isFinished)
        #expect(quiz.results.totalSubmissions == 2)
    }

    @Test
    func quizzesOfTheSameStudySetHaveIndependentProgress() {
        let studySet = makeStudySet()
        var firstQuiz = Quiz(studySet: studySet)
        let secondQuiz = Quiz(studySet: studySet)

        firstQuiz.submit(answer: "Huis")

        #expect(firstQuiz.results.totalSubmissions == 1)
        #expect(secondQuiz.results.totalSubmissions == 0)
        #expect(secondQuiz.currentStudyItemIndex == 0)
    }

    private func makeStudySet() -> StudySet {
        var studySet = StudySet(name: "French")
        studySet.add(StudyItem(question: "Maison", answer: "Huis"))
        studySet.add(StudyItem(question: "Chat", answer: "Kat"))
        return studySet
    }
}
