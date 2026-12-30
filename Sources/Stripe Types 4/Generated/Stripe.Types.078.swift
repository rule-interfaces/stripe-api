public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationVerificationData: Hashable, Sendable, JSON.Coded {
        public var addressLine1Check: Stripe.IssuingAuthorizationVerificationData.AddressLine1Check
        public var addressPostalCodeCheck: Stripe.IssuingAuthorizationVerificationData.AddressPostalCodeCheck
        public var cvcCheck: Stripe.IssuingAuthorizationVerificationData.CvcCheck
        public var expiryCheck: Stripe.IssuingAuthorizationVerificationData.ExpiryCheck
        public var authenticationExemption: Stripe.IssuingAuthorizationAuthenticationExemption?
        public var postalCode: String?
        public var threeDSecure: Stripe.IssuingAuthorizationThreeDSecure?

        public init(
            addressLine1Check: Stripe.IssuingAuthorizationVerificationData.AddressLine1Check,
            addressPostalCodeCheck: Stripe.IssuingAuthorizationVerificationData.AddressPostalCodeCheck,
            cvcCheck: Stripe.IssuingAuthorizationVerificationData.CvcCheck,
            expiryCheck: Stripe.IssuingAuthorizationVerificationData.ExpiryCheck,
            authenticationExemption: Stripe.IssuingAuthorizationAuthenticationExemption? = nil,
            postalCode: String? = nil,
            threeDSecure: Stripe.IssuingAuthorizationThreeDSecure? = nil
        ) {
            self.addressLine1Check = addressLine1Check
            self.addressPostalCodeCheck = addressPostalCodeCheck
            self.cvcCheck = cvcCheck
            self.expiryCheck = expiryCheck
            self.authenticationExemption = authenticationExemption
            self.postalCode = postalCode
            self.threeDSecure = threeDSecure
        }
    }
}

extension Stripe.IssuingAuthorizationVerificationData.AddressLine1Check {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "match": .match
            case "mismatch": .mismatch
            case "not_provided": .notProvided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .match: "match"
        case .mismatch: "mismatch"
        case .notProvided: "not_provided"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationVerificationData.AddressPostalCodeCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "match": .match
            case "mismatch": .mismatch
            case "not_provided": .notProvided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .match: "match"
        case .mismatch: "mismatch"
        case .notProvided: "not_provided"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationVerificationData.CvcCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "match": .match
            case "mismatch": .mismatch
            case "not_provided": .notProvided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .match: "match"
        case .mismatch: "mismatch"
        case .notProvided: "not_provided"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationVerificationData.ExpiryCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "match": .match
            case "mismatch": .mismatch
            case "not_provided": .notProvided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .match: "match"
        case .mismatch: "mismatch"
        case .notProvided: "not_provided"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationVerificationData {
    public enum AddressLine1Check: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case match
        case mismatch
        case notProvided
        case other(String)
    }
}

extension Stripe.IssuingAuthorizationVerificationData {
    public enum AddressPostalCodeCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case match
        case mismatch
        case notProvided
        case other(String)
    }
}

extension Stripe.IssuingAuthorizationVerificationData {
    public enum CvcCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case match
        case mismatch
        case notProvided
        case other(String)
    }
}

extension Stripe.IssuingAuthorizationVerificationData {
    public enum ExpiryCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case match
        case mismatch
        case notProvided
        case other(String)
    }
}
