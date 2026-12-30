public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationFraudChallenge: Hashable, Sendable, JSON.Coded {
        public let channel: Stripe.IssuingAuthorizationFraudChallenge.Channel
        public var status: Stripe.IssuingAuthorizationFraudChallenge.Status
        public var undeliverableReason: Stripe.IssuingAuthorizationFraudChallenge.UndeliverableReason?

        public init(status: Stripe.IssuingAuthorizationFraudChallenge.Status, undeliverableReason: Stripe.IssuingAuthorizationFraudChallenge.UndeliverableReason? = nil) {
            self.status = status
            self.undeliverableReason = undeliverableReason
            self.channel = .sms
        }

        private init(
            channel: Stripe.IssuingAuthorizationFraudChallenge.Channel,
            status: Stripe.IssuingAuthorizationFraudChallenge.Status,
            undeliverableReason: Stripe.IssuingAuthorizationFraudChallenge.UndeliverableReason?
        ) {
            self.channel = channel
            self.status = status
            self.undeliverableReason = undeliverableReason
        }
    }
}

extension Stripe.IssuingAuthorizationFraudChallenge.Channel {
    public var description: String { rawValue }
}

extension Stripe.IssuingAuthorizationFraudChallenge.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "expired": .expired
            case "pending": .pending
            case "rejected": .rejected
            case "undeliverable": .undeliverable
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expired: "expired"
        case .pending: "pending"
        case .rejected: "rejected"
        case .undeliverable: "undeliverable"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationFraudChallenge.UndeliverableReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_phone_number": .noPhoneNumber
            case "unsupported_phone_number": .unsupportedPhoneNumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noPhoneNumber: "no_phone_number"
        case .unsupportedPhoneNumber: "unsupported_phone_number"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationFraudChallenge {
    public enum Channel: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sms
    }
}

extension Stripe.IssuingAuthorizationFraudChallenge {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expired
        case pending
        case rejected
        case undeliverable
        case verified
        case other(String)
    }
}

extension Stripe.IssuingAuthorizationFraudChallenge {
    public enum UndeliverableReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noPhoneNumber
        case unsupportedPhoneNumber
        case other(String)
    }
}
