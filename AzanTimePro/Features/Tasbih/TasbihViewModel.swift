import Foundation

@Observable
final class TasbihViewModel {
    var count = 0
    var targetCount = 33
    var currentPhrase = "سبحان الله"

    static let defaultPhrases = [
        "سبحان الله",
        "الحمد لله",
        "الله أكبر",
        "لا إله إلا الله",
        "أستغفر الله",
        "لا حول ولا قوة إلا بالله"
    ]

    func increment() {
        count += 1
    }

    func reset() {
        count = 0
    }
}
