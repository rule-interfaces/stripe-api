public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationRejectedCard: Hashable, Sendable, JSON.Coded {
        public var addressLine1Check: Stripe.InsightsResourcesPaymentEvaluationRejectedCard.AddressLine1Check
        public var addressPostalCodeCheck: Stripe.InsightsResourcesPaymentEvaluationRejectedCard.AddressPostalCodeCheck
        public var cvcCheck: Stripe.InsightsResourcesPaymentEvaluationRejectedCard.CvcCheck
        public var reason: Stripe.InsightsResourcesPaymentEvaluationRejectedCard.Reason

        public init(
            addressLine1Check: Stripe.InsightsResourcesPaymentEvaluationRejectedCard.AddressLine1Check,
            addressPostalCodeCheck: Stripe.InsightsResourcesPaymentEvaluationRejectedCard.AddressPostalCodeCheck,
            cvcCheck: Stripe.InsightsResourcesPaymentEvaluationRejectedCard.CvcCheck,
            reason: Stripe.InsightsResourcesPaymentEvaluationRejectedCard.Reason
        ) {
            self.addressLine1Check = addressLine1Check
            self.addressPostalCodeCheck = addressPostalCodeCheck
            self.cvcCheck = cvcCheck
            self.reason = reason
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationRejectedCard.AddressLine1Check {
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

extension Stripe.InsightsResourcesPaymentEvaluationRejectedCard.AddressPostalCodeCheck {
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

extension Stripe.InsightsResourcesPaymentEvaluationRejectedCard.CvcCheck {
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

extension Stripe.InsightsResourcesPaymentEvaluationRejectedCard.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authentication_failed": .authenticationFailed
            case "do_not_honor": .doNotHonor
            case "expired": .expired
            case "incorrect_cvc": .incorrectCvc
            case "incorrect_number": .incorrectNumber
            case "incorrect_postal_code": .incorrectPostalCode
            case "insufficient_funds": .insufficientFunds
            case "invalid_account": .invalidAccount
            case "lost_card": .lostCard
            case "other": .other
            case "processing_error": .processingError
            case "reported_stolen": .reportedStolen
            case "try_again_later": .tryAgainLater
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticationFailed: "authentication_failed"
        case .doNotHonor: "do_not_honor"
        case .expired: "expired"
        case .incorrectCvc: "incorrect_cvc"
        case .incorrectNumber: "incorrect_number"
        case .incorrectPostalCode: "incorrect_postal_code"
        case .insufficientFunds: "insufficient_funds"
        case .invalidAccount: "invalid_account"
        case .lostCard: "lost_card"
        case .other: "other"
        case .processingError: "processing_error"
        case .reportedStolen: "reported_stolen"
        case .tryAgainLater: "try_again_later"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationRejectedCard {
    public enum AddressLine1Check: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case pass
        case unavailable
        case unchecked
        case other(String)
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationRejectedCard {
    public enum AddressPostalCodeCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case pass
        case unavailable
        case unchecked
        case other(String)
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationRejectedCard {
    public enum CvcCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case pass
        case unavailable
        case unchecked
        case other(String)
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationRejectedCard {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticationFailed
        case doNotHonor
        case expired
        case incorrectCvc
        case incorrectNumber
        case incorrectPostalCode
        case insufficientFunds
        case invalidAccount
        case lostCard
        case other
        case processingError
        case reportedStolen
        case tryAgainLater
        case otherValue(String)
    }
}
