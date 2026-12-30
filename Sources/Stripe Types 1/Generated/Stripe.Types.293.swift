public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationSucceededCard: Hashable, Sendable, JSON.Coded {
        public var addressLine1Check: Stripe.InsightsResourcesPaymentEvaluationSucceededCard.AddressLine1Check
        public var addressPostalCodeCheck: Stripe.InsightsResourcesPaymentEvaluationSucceededCard.AddressPostalCodeCheck
        public var cvcCheck: Stripe.InsightsResourcesPaymentEvaluationSucceededCard.CvcCheck

        public init(
            addressLine1Check: Stripe.InsightsResourcesPaymentEvaluationSucceededCard.AddressLine1Check,
            addressPostalCodeCheck: Stripe.InsightsResourcesPaymentEvaluationSucceededCard.AddressPostalCodeCheck,
            cvcCheck: Stripe.InsightsResourcesPaymentEvaluationSucceededCard.CvcCheck
        ) {
            self.addressLine1Check = addressLine1Check
            self.addressPostalCodeCheck = addressPostalCodeCheck
            self.cvcCheck = cvcCheck
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationSucceededCard.AddressLine1Check {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fail": .fail
            case "pass": .pass
            case "unavailable": .unavailable
            case "unchecked": .unchecked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "fail"
        case .pass: "pass"
        case .unavailable: "unavailable"
        case .unchecked: "unchecked"
        case .other(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationSucceededCard.AddressPostalCodeCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fail": .fail
            case "pass": .pass
            case "unavailable": .unavailable
            case "unchecked": .unchecked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "fail"
        case .pass: "pass"
        case .unavailable: "unavailable"
        case .unchecked: "unchecked"
        case .other(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationSucceededCard.CvcCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fail": .fail
            case "pass": .pass
            case "unavailable": .unavailable
            case "unchecked": .unchecked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "fail"
        case .pass: "pass"
        case .unavailable: "unavailable"
        case .unchecked: "unchecked"
        case .other(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationSucceededCard {
    public enum AddressLine1Check: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case pass
        case unavailable
        case unchecked
        case other(String)
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationSucceededCard {
    public enum AddressPostalCodeCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case pass
        case unavailable
        case unchecked
        case other(String)
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationSucceededCard {
    public enum CvcCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case pass
        case unavailable
        case unchecked
        case other(String)
    }
}
