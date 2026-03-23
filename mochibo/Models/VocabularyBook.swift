import Foundation
import FirebaseFirestore

struct VocabularyBook: Codable, Identifiable {
    @DocumentID var id: String?
    var name: String
    var icon: String
    var phraseCount: Int
    var createdAt: Date

    init(name: String, icon: String = "book.fill", phraseCount: Int = 0, createdAt: Date = .now) {
        self.name = name
        self.icon = icon
        self.phraseCount = phraseCount
        self.createdAt = createdAt
    }
}
