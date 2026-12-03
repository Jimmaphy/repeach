import Testing
@testable import Repeach

@MainActor
struct StudySetTests {
    @Test
    func aNewStudySetIsEmpty() {
        let studySet = StudySet(name: "French")

        #expect(studySet.name == "French")
        #expect(studySet.items.isEmpty)
    }

    @Test
    func addingItemsPreservesTheirOrder() {
        var studySet = StudySet(name: "French")
        studySet.add(StudyItem(question: "Maison", answer: "Huis"))
        studySet.add(StudyItem(question: "Chat", answer: "Kat"))

        #expect(studySet.items.map(\.question) == ["Maison", "Chat"])
        #expect(studySet.items.map(\.answer) == ["Huis", "Kat"])
    }
}
