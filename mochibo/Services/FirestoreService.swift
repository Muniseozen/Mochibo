import Foundation
import FirebaseAuth
import FirebaseFirestore

@MainActor
final class FirestoreService: ObservableObject {
    @Published var books: [VocabularyBook] = []
    @Published var phrases: [Phrase] = []
    @Published var isLoading = false

    private let db = Firestore.firestore()
    private var booksListener: ListenerRegistration?
    private var phrasesListener: ListenerRegistration?

    // MARK: - User Root

    private var userDoc: DocumentReference? {
        guard let uid = Auth.auth().currentUser?.uid else { return nil }
        return db.collection("users").document(uid)
    }

    private var booksCollection: CollectionReference? {
        userDoc?.collection("books")
    }

    // MARK: - Books Listener

    func startListening() {
        guard let collection = booksCollection else { return }
        isLoading = true

        booksListener = collection
            .order(by: "createdAt", descending: false)
            .addSnapshotListener { [weak self] snapshot, error in
                Task { @MainActor in
                    guard let self else { return }
                    self.isLoading = false

                    if let error {
                        print("Firestore books error: \(error.localizedDescription)")
                        return
                    }

                    self.books = snapshot?.documents.compactMap { doc in
                        try? doc.data(as: VocabularyBook.self)
                    } ?? []
                }
            }
    }

    func stopListening() {
        booksListener?.remove()
        booksListener = nil
        books = []
        stopListeningPhrases()
    }

    // MARK: - Books CRUD

    func addBook(name: String, icon: String) async throws {
        guard let collection = booksCollection else { return }
        let book = VocabularyBook(name: name, icon: icon)
        try collection.addDocument(from: book)
    }

    func deleteBook(_ book: VocabularyBook) async throws {
        guard let collection = booksCollection,
              let id = book.id else { return }

        // サブコレクションのフレーズも削除
        let phrasesSnap = try await collection.document(id).collection("phrases").getDocuments()
        for doc in phrasesSnap.documents {
            try await doc.reference.delete()
        }

        try await collection.document(id).delete()
    }

    // MARK: - Phrases Listener

    func startListeningPhrases(bookId: String) {
        stopListeningPhrases()
        guard let collection = booksCollection else { return }

        let phrasesRef = collection.document(bookId).collection("phrases")

        phrasesListener = phrasesRef
            .order(by: "createdAt", descending: true)
            .addSnapshotListener { [weak self] snapshot, error in
                Task { @MainActor in
                    guard let self else { return }

                    if let error {
                        print("Firestore phrases error: \(error.localizedDescription)")
                        return
                    }

                    self.phrases = snapshot?.documents.compactMap { doc in
                        try? doc.data(as: Phrase.self)
                    } ?? []
                }
            }
    }

    func stopListeningPhrases() {
        phrasesListener?.remove()
        phrasesListener = nil
        phrases = []
    }

    // MARK: - Phrases CRUD

    func addPhrase(bookId: String, originalText: String, translatedText: String) async throws {
        guard let collection = booksCollection else { return }
        let phrase = Phrase(originalText: originalText, translatedText: translatedText)
        let bookRef = collection.document(bookId)
        try bookRef.collection("phrases").addDocument(from: phrase)
        try await bookRef.updateData(["phraseCount": FieldValue.increment(Int64(1))])
    }

    func deletePhrase(bookId: String, phrase: Phrase) async throws {
        guard let collection = booksCollection,
              let phraseId = phrase.id else { return }
        let bookRef = collection.document(bookId)
        try await bookRef.collection("phrases").document(phraseId).delete()
        try await bookRef.updateData(["phraseCount": FieldValue.increment(Int64(-1))])
    }
}
