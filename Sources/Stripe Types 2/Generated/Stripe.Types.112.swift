public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonRaceDetails: Hashable, Sendable, JSON.Coded {
        public var race: [Stripe.PersonRaceDetails.Race]?
        public var raceOther: String?

        public init(race: [Stripe.PersonRaceDetails.Race]? = nil, raceOther: String? = nil) {
            self.race = race
            self.raceOther = raceOther
        }
    }
}

extension Stripe.PersonRaceDetails.Race {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "african_american": .africanAmerican
            case "american_indian_or_alaska_native": .americanIndianOrAlaskaNative
            case "asian": .asian
            case "asian_indian": .asianIndian
            case "black_or_african_american": .blackOrAfricanAmerican
            case "chinese": .chinese
            case "ethiopian": .ethiopian
            case "filipino": .filipino
            case "guamanian_or_chamorro": .guamanianOrChamorro
            case "haitian": .haitian
            case "jamaican": .jamaican
            case "japanese": .japanese
            case "korean": .korean
            case "native_hawaiian": .nativeHawaiian
            case "native_hawaiian_or_other_pacific_islander": .nativeHawaiianOrOtherPacificIslander
            case "nigerian": .nigerian
            case "other_asian": .otherAsian
            case "other_black_or_african_american": .otherBlackOrAfricanAmerican
            case "other_pacific_islander": .otherPacificIslander
            case "prefer_not_to_answer": .preferNotToAnswer
            case "samoan": .samoan
            case "somali": .somali
            case "vietnamese": .vietnamese
            case "white": .white
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .africanAmerican: "african_american"
        case .americanIndianOrAlaskaNative: "american_indian_or_alaska_native"
        case .asian: "asian"
        case .asianIndian: "asian_indian"
        case .blackOrAfricanAmerican: "black_or_african_american"
        case .chinese: "chinese"
        case .ethiopian: "ethiopian"
        case .filipino: "filipino"
        case .guamanianOrChamorro: "guamanian_or_chamorro"
        case .haitian: "haitian"
        case .jamaican: "jamaican"
        case .japanese: "japanese"
        case .korean: "korean"
        case .nativeHawaiian: "native_hawaiian"
        case .nativeHawaiianOrOtherPacificIslander: "native_hawaiian_or_other_pacific_islander"
        case .nigerian: "nigerian"
        case .otherAsian: "other_asian"
        case .otherBlackOrAfricanAmerican: "other_black_or_african_american"
        case .otherPacificIslander: "other_pacific_islander"
        case .preferNotToAnswer: "prefer_not_to_answer"
        case .samoan: "samoan"
        case .somali: "somali"
        case .vietnamese: "vietnamese"
        case .white: "white"
        case .other(let value): value
        }
    }
}

extension Stripe.PersonRaceDetails {
    public enum Race: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case africanAmerican
        case americanIndianOrAlaskaNative
        case asian
        case asianIndian
        case blackOrAfricanAmerican
        case chinese
        case ethiopian
        case filipino
        case guamanianOrChamorro
        case haitian
        case jamaican
        case japanese
        case korean
        case nativeHawaiian
        case nativeHawaiianOrOtherPacificIslander
        case nigerian
        case otherAsian
        case otherBlackOrAfricanAmerican
        case otherPacificIslander
        case preferNotToAnswer
        case samoan
        case somali
        case vietnamese
        case white
        case other(String)
    }
}
