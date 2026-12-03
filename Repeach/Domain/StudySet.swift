struct StudySet {
    var name: String
    private(set) var items: [StudyItem] = []
    
    mutating func add(_ item: StudyItem) {
        items.append(item)
    }
}
