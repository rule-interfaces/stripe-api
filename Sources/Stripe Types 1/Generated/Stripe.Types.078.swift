public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingPersonalizationDesignRejectionReasons: Hashable, Sendable, JSON.Coded {
        public var cardLogo: [Stripe.IssuingPersonalizationDesignRejectionReasons.CardLogo]?
        public var carrierText: [Stripe.IssuingPersonalizationDesignRejectionReasons.CarrierText]?

        public init(cardLogo: [Stripe.IssuingPersonalizationDesignRejectionReasons.CardLogo]? = nil, carrierText: [Stripe.IssuingPersonalizationDesignRejectionReasons.CarrierText]? = nil) {
            self.cardLogo = cardLogo
            self.carrierText = carrierText
        }
    }
}

extension Stripe.IssuingPersonalizationDesignRejectionReasons.CardLogo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "geographic_location": .geographicLocation
            case "inappropriate": .inappropriate
            case "network_name": .networkName
            case "non_binary_image": .nonBinaryImage
            case "non_fiat_currency": .nonFiatCurrency
            case "other": .other
            case "other_entity": .otherEntity
            case "promotional_material": .promotionalMaterial
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .geographicLocation: "geographic_location"
        case .inappropriate: "inappropriate"
        case .networkName: "network_name"
        case .nonBinaryImage: "non_binary_image"
        case .nonFiatCurrency: "non_fiat_currency"
        case .other: "other"
        case .otherEntity: "other_entity"
        case .promotionalMaterial: "promotional_material"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.IssuingPersonalizationDesignRejectionReasons.CarrierText {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "geographic_location": .geographicLocation
            case "inappropriate": .inappropriate
            case "network_name": .networkName
            case "non_fiat_currency": .nonFiatCurrency
            case "other": .other
            case "other_entity": .otherEntity
            case "promotional_material": .promotionalMaterial
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .geographicLocation: "geographic_location"
        case .inappropriate: "inappropriate"
        case .networkName: "network_name"
        case .nonFiatCurrency: "non_fiat_currency"
        case .other: "other"
        case .otherEntity: "other_entity"
        case .promotionalMaterial: "promotional_material"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.IssuingPersonalizationDesignRejectionReasons {
    public enum CardLogo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case geographicLocation
        case inappropriate
        case networkName
        case nonBinaryImage
        case nonFiatCurrency
        case other
        case otherEntity
        case promotionalMaterial
        case otherValue(String)
    }
}

extension Stripe.IssuingPersonalizationDesignRejectionReasons {
    public enum CarrierText: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case geographicLocation
        case inappropriate
        case networkName
        case nonFiatCurrency
        case other
        case otherEntity
        case promotionalMaterial
        case otherValue(String)
    }
}
