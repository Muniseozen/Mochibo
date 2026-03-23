import Foundation
import FirebaseFirestore

struct Phrase: Codable, Identifiable {
    @DocumentID var id: String?
    var originalText: String
    var translatedText: String
    var createdAt: Date

    init(originalText: String, translatedText: String, createdAt: Date = .now) {
        self.originalText = originalText
        self.translatedText = translatedText
        self.createdAt = createdAt
    }
}
