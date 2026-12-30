public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Review: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.Review.Object
        public var open: Bool
        public var openedReason: Stripe.Review.OpenedReason
        public var reason: String
        public var billingZip: String?
        public var charge: Stripe.Expandable<Stripe.Charge>?
        public var closedReason: Stripe.Review.ClosedReason?
        public var ipAddress: String?
        public var ipAddressLocation: Stripe.RadarReviewResourceLocation?
        public var paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?
        public var session: Stripe.RadarReviewResourceSession?

        public init(
            created: Int64,
            id: String,
            livemode: Bool,
            open: Bool,
            openedReason: Stripe.Review.OpenedReason,
            reason: String,
            billingZip: String? = nil,
            charge: Stripe.Expandable<Stripe.Charge>? = nil,
            closedReason: Stripe.Review.ClosedReason? = nil,
            ipAddress: String? = nil,
            ipAddressLocation: Stripe.RadarReviewResourceLocation? = nil,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>? = nil,
            session: Stripe.RadarReviewResourceSession? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.open = open
            self.openedReason = openedReason
            self.reason = reason
            self.billingZip = billingZip
            self.charge = charge
            self.closedReason = closedReason
            self.ipAddress = ipAddress
            self.ipAddressLocation = ipAddressLocation
            self.paymentIntent = paymentIntent
            self.session = session
            self.object = .review
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.Review.Object,
            open: Bool,
            openedReason: Stripe.Review.OpenedReason,
            reason: String,
            billingZip: String?,
            charge: Stripe.Expandable<Stripe.Charge>?,
            closedReason: Stripe.Review.ClosedReason?,
            ipAddress: String?,
            ipAddressLocation: Stripe.RadarReviewResourceLocation?,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?,
            session: Stripe.RadarReviewResourceSession?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.open = open
            self.openedReason = openedReason
            self.reason = reason
            self.billingZip = billingZip
            self.charge = charge
            self.closedReason = closedReason
            self.ipAddress = ipAddress
            self.ipAddressLocation = ipAddressLocation
            self.paymentIntent = paymentIntent
            self.session = session
        }
    }
}

extension Stripe.Review.ClosedReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "acknowledged": .acknowledged
            case "approved": .approved
            case "canceled": .canceled
            case "disputed": .disputed
            case "payment_never_settled": .paymentNeverSettled
            case "redacted": .redacted
            case "refunded": .refunded
            case "refunded_as_fraud": .refundedAsFraud
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acknowledged: "acknowledged"
        case .approved: "approved"
        case .canceled: "canceled"
        case .disputed: "disputed"
        case .paymentNeverSettled: "payment_never_settled"
        case .redacted: "redacted"
        case .refunded: "refunded"
        case .refundedAsFraud: "refunded_as_fraud"
        case .other(let value): value
        }
    }
}

extension Stripe.Review.Object {
    public var description: String { rawValue }
}

extension Stripe.Review.OpenedReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual": .manual
            case "rule": .rule
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "manual"
        case .rule: "rule"
        case .other(let value): value
        }
    }
}

extension Stripe.Review {
    public enum ClosedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acknowledged
        case approved
        case canceled
        case disputed
        case paymentNeverSettled
        case redacted
        case refunded
        case refundedAsFraud
        case other(String)
    }
}

extension Stripe.Review {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case review
    }
}

extension Stripe.Review {
    public enum OpenedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case rule
        case other(String)
    }
}
