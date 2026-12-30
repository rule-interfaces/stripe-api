public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure: Hashable, Sendable, JSON.Coded {
        public var authenticationFlow: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.AuthenticationFlow?
        public var electronicCommerceIndicator: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.ElectronicCommerceIndicator?
        public var exemptionIndicator: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.ExemptionIndicator?
        public var exemptionIndicatorApplied: Bool?
        public var result: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.Result?
        public var resultReason: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.ResultReason?
        public var version: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.Version?

        public init(
            authenticationFlow: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.AuthenticationFlow? = nil,
            electronicCommerceIndicator: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.ElectronicCommerceIndicator? = nil,
            exemptionIndicator: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.ExemptionIndicator? = nil,
            exemptionIndicatorApplied: Bool? = nil,
            result: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.Result? = nil,
            resultReason: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.ResultReason? = nil,
            version: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.Version? = nil
        ) {
            self.authenticationFlow = authenticationFlow
            self.electronicCommerceIndicator = electronicCommerceIndicator
            self.exemptionIndicator = exemptionIndicator
            self.exemptionIndicatorApplied = exemptionIndicatorApplied
            self.result = result
            self.resultReason = resultReason
            self.version = version
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.AuthenticationFlow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "frictionless": .frictionless
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .frictionless: "frictionless"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.ElectronicCommerceIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            case "05": ._05
            case "06": ._06
            case "07": ._07
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case ._04: "04"
        case ._05: "05"
        case ._06: "06"
        case ._07: "07"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.ExemptionIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low_risk": .lowRisk
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lowRisk: "low_risk"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "attempt_acknowledged": .attemptAcknowledged
            case "authenticated": .authenticated
            case "data_share_only": .dataShareOnly
            case "exempted": .exempted
            case "failed": .failed
            case "not_supported": .notSupported
            case "processing_error": .processingError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attemptAcknowledged: "attempt_acknowledged"
        case .authenticated: "authenticated"
        case .dataShareOnly: "data_share_only"
        case .exempted: "exempted"
        case .failed: "failed"
        case .notSupported: "not_supported"
        case .processingError: "processing_error"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.ResultReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abandoned": .abandoned
            case "bypassed": .bypassed
            case "canceled": .canceled
            case "card_not_enrolled": .cardNotEnrolled
            case "network_not_supported": .networkNotSupported
            case "protocol_error": .protocolError
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abandoned: "abandoned"
        case .bypassed: "bypassed"
        case .canceled: "canceled"
        case .cardNotEnrolled: "card_not_enrolled"
        case .networkNotSupported: "network_not_supported"
        case .protocolError: "protocol_error"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure.Version {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1.0.2": ._102
            case "2.1.0": ._210
            case "2.2.0": ._220
            case "2.3.0": ._230
            case "2.3.1": ._231
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._102: "1.0.2"
        case ._210: "2.1.0"
        case ._220: "2.2.0"
        case ._230: "2.3.0"
        case ._231: "2.3.1"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure {
    public enum AuthenticationFlow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case frictionless
        case other(String)
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure {
    public enum ElectronicCommerceIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _05
        case _06
        case _07
        case other(String)
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure {
    public enum ExemptionIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lowRisk
        case none
        case other(String)
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attemptAcknowledged
        case authenticated
        case dataShareOnly
        case exempted
        case failed
        case notSupported
        case processingError
        case other(String)
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure {
    public enum ResultReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abandoned
        case bypassed
        case canceled
        case cardNotEnrolled
        case networkNotSupported
        case protocolError
        case rejected
        case other(String)
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure {
    public enum Version: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _102
        case _210
        case _220
        case _230
        case _231
        case other(String)
    }
}
