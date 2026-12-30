public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardApplePay: Hashable, Sendable, JSON.Coded {
        public var eligible: Bool
        public var ineligibleReason: Stripe.IssuingCardApplePay.IneligibleReason?

        public init(eligible: Bool, ineligibleReason: Stripe.IssuingCardApplePay.IneligibleReason? = nil) {
            self.eligible = eligible
            self.ineligibleReason = ineligibleReason
        }
    }
}

extension Stripe.IssuingCardApplePay.IneligibleReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "missing_agreement": .missingAgreement
            case "missing_cardholder_contact": .missingCardholderContact
            case "unsupported_region": .unsupportedRegion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .missingAgreement: "missing_agreement"
        case .missingCardholderContact: "missing_cardholder_contact"
        case .unsupportedRegion: "unsupported_region"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardApplePay {
    public enum IneligibleReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case missingAgreement
        case missingCardholderContact
        case unsupportedRegion
        case other(String)
    }
}
