public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingPhysicalBundleFeatures: Hashable, Sendable, JSON.Coded {
        public var cardLogo: Stripe.IssuingPhysicalBundleFeatures.CardLogo
        public var carrierText: Stripe.IssuingPhysicalBundleFeatures.CarrierText
        public var secondLine: Stripe.IssuingPhysicalBundleFeatures.SecondLine

        public init(
            cardLogo: Stripe.IssuingPhysicalBundleFeatures.CardLogo,
            carrierText: Stripe.IssuingPhysicalBundleFeatures.CarrierText,
            secondLine: Stripe.IssuingPhysicalBundleFeatures.SecondLine
        ) {
            self.cardLogo = cardLogo
            self.carrierText = carrierText
            self.secondLine = secondLine
        }
    }
}

extension Stripe.IssuingPhysicalBundleFeatures.CardLogo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "optional": .optional
            case "required": .required
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optional: "optional"
        case .required: "required"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingPhysicalBundleFeatures.CarrierText {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "optional": .optional
            case "required": .required
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optional: "optional"
        case .required: "required"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingPhysicalBundleFeatures.SecondLine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "optional": .optional
            case "required": .required
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optional: "optional"
        case .required: "required"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingPhysicalBundleFeatures {
    public enum CardLogo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case unsupported
        case other(String)
    }
}

extension Stripe.IssuingPhysicalBundleFeatures {
    public enum CarrierText: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case unsupported
        case other(String)
    }
}

extension Stripe.IssuingPhysicalBundleFeatures {
    public enum SecondLine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case unsupported
        case other(String)
    }
}
