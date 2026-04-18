import Foundation
import Adhan

enum CalculationMethodOption: String, CaseIterable, Identifiable, Codable {
    case muslimWorldLeague
    case egyptian
    case karachi
    case ummAlQura
    case dubai
    case qatar
    case kuwait
    case moonsightingCommittee
    case singapore
    case turkey
    case tehran
    case northAmerica

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .muslimWorldLeague: "Muslim World League"
        case .egyptian: "Egyptian General Authority"
        case .karachi: "University of Islamic Sciences, Karachi"
        case .ummAlQura: "Umm al-Qura University, Makkah"
        case .dubai: "Dubai"
        case .qatar: "Qatar"
        case .kuwait: "Kuwait"
        case .moonsightingCommittee: "Moonsighting Committee"
        case .singapore: "Singapore"
        case .turkey: "Diyanet İşleri Başkanlığı, Turkey"
        case .tehran: "Institute of Geophysics, Tehran"
        case .northAmerica: "ISNA (North America)"
        }
    }

    var adhanMethod: CalculationMethod {
        switch self {
        case .muslimWorldLeague: .muslimWorldLeague
        case .egyptian: .egyptian
        case .karachi: .karachi
        case .ummAlQura: .ummAlQura
        case .dubai: .dubai
        case .qatar: .qatar
        case .kuwait: .kuwait
        case .moonsightingCommittee: .moonsightingCommittee
        case .singapore: .singapore
        case .turkey: .turkey
        case .tehran: .tehran
        case .northAmerica: .northAmerica
        }
    }

    var aladhanMethodId: Int {
        switch self {
        case .muslimWorldLeague: 3
        case .egyptian: 5
        case .karachi: 1
        case .ummAlQura: 4
        case .dubai: 16
        case .qatar: 10
        case .kuwait: 9
        case .moonsightingCommittee: 15
        case .singapore: 11
        case .turkey: 13
        case .tehran: 7
        case .northAmerica: 2
        }
    }
}

enum MadhabOption: String, CaseIterable, Identifiable, Codable {
    case shafi
    case hanafi

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .shafi: "Shafi'i / Maliki / Hanbali"
        case .hanafi: "Hanafi"
        }
    }

    var adhanMadhab: Madhab {
        switch self {
        case .shafi: .shafi
        case .hanafi: .hanafi
        }
    }
}
