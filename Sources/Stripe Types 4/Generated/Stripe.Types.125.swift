public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardShippingAddressValidation: Hashable, Sendable, JSON.Coded {
        public var mode: Stripe.IssuingCardShippingAddressValidation.Mode
        public var normalizedAddress: Stripe.Address?
        public var result: Stripe.IssuingCardShippingAddressValidation.Result?

        public init(mode: Stripe.IssuingCardShippingAddressValidation.Mode, normalizedAddress: Stripe.Address? = nil, result: Stripe.IssuingCardShippingAddressValidation.Result? = nil) {
            self.mode = mode
            self.normalizedAddress = normalizedAddress
            self.result = result
        }
    }
}

extension Stripe.IssuingCardShippingAddressValidation.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "normalization_only": .normalizationOnly
            case "validation_and_normalization": .validationAndNormalization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .normalizationOnly: "normalization_only"
        case .validationAndNormalization: "validation_and_normalization"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardShippingAddressValidation.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "indeterminate": .indeterminate
            case "likely_deliverable": .likelyDeliverable
            case "likely_undeliverable": .likelyUndeliverable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indeterminate: "indeterminate"
        case .likelyDeliverable: "likely_deliverable"
        case .likelyUndeliverable: "likely_undeliverable"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardShippingAddressValidation {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case normalizationOnly
        case validationAndNormalization
        case other(String)
    }
}

extension Stripe.IssuingCardShippingAddressValidation {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indeterminate
        case likelyDeliverable
        case likelyUndeliverable
        case other(String)
    }
}
