public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureDetails: Hashable, Sendable, JSON.Coded {
        public var authenticationFlow: Stripe.ThreeDSecureDetails.AuthenticationFlow?
        public var electronicCommerceIndicator: Stripe.ThreeDSecureDetails.ElectronicCommerceIndicator?
        public var result: Stripe.ThreeDSecureDetails.Result?
        public var resultReason: Stripe.ThreeDSecureDetails.ResultReason?
        public var transactionId: String?
        public var version: Stripe.ThreeDSecureDetails.Version?

        public init(
            authenticationFlow: Stripe.ThreeDSecureDetails.AuthenticationFlow? = nil,
            electronicCommerceIndicator: Stripe.ThreeDSecureDetails.ElectronicCommerceIndicator? = nil,
            result: Stripe.ThreeDSecureDetails.Result? = nil,
            resultReason: Stripe.ThreeDSecureDetails.ResultReason? = nil,
            transactionId: String? = nil,
            version: Stripe.ThreeDSecureDetails.Version? = nil
        ) {
            self.authenticationFlow = authenticationFlow
            self.electronicCommerceIndicator = electronicCommerceIndicator
            self.result = result
            self.resultReason = resultReason
            self.transactionId = transactionId
            self.version = version
        }
    }
}

extension Stripe.ThreeDSecureDetails.AuthenticationFlow {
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

extension Stripe.ThreeDSecureDetails.ElectronicCommerceIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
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
        case ._05: "05"
        case ._06: "06"
        case ._07: "07"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureDetails.Result {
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

extension Stripe.ThreeDSecureDetails.ResultReason {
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

extension Stripe.ThreeDSecureDetails.Version {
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

extension Stripe.ThreeDSecureDetails {
    public enum AuthenticationFlow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case frictionless
        case other(String)
    }
}

extension Stripe.ThreeDSecureDetails {
    public enum ElectronicCommerceIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _05
        case _06
        case _07
        case other(String)
    }
}

extension Stripe.ThreeDSecureDetails {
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

extension Stripe.ThreeDSecureDetails {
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

extension Stripe.ThreeDSecureDetails {
    public enum Version: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _102
        case _210
        case _220
        case _230
        case _231
        case other(String)
    }
}
