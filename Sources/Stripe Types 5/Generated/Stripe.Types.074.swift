public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingDisputeEvidence: Hashable, Sendable, JSON.Coded {
        public var reason: Stripe.IssuingDisputeEvidence.Reason
        public var canceled: Stripe.IssuingDisputeCanceledEvidence?
        public var duplicate: Stripe.IssuingDisputeDuplicateEvidence?
        public var fraudulent: Stripe.IssuingDisputeFraudulentEvidence?
        public var merchandiseNotAsDescribed: Stripe.IssuingDisputeMerchandiseNotAsDescribedEvidence?
        public var noValidAuthorization: Stripe.IssuingDisputeNoValidAuthorizationEvidence?
        public var notReceived: Stripe.IssuingDisputeNotReceivedEvidence?
        public var other: Stripe.IssuingDisputeOtherEvidence?
        public var serviceNotAsDescribed: Stripe.IssuingDisputeServiceNotAsDescribedEvidence?

        @inline(never)
        public init(
            reason: Stripe.IssuingDisputeEvidence.Reason,
            canceled: Stripe.IssuingDisputeCanceledEvidence? = nil,
            duplicate: Stripe.IssuingDisputeDuplicateEvidence? = nil,
            fraudulent: Stripe.IssuingDisputeFraudulentEvidence? = nil,
            merchandiseNotAsDescribed: Stripe.IssuingDisputeMerchandiseNotAsDescribedEvidence? = nil,
            noValidAuthorization: Stripe.IssuingDisputeNoValidAuthorizationEvidence? = nil,
            notReceived: Stripe.IssuingDisputeNotReceivedEvidence? = nil,
            other: Stripe.IssuingDisputeOtherEvidence? = nil,
            serviceNotAsDescribed: Stripe.IssuingDisputeServiceNotAsDescribedEvidence? = nil
        ) {
            self.reason = reason
            self.canceled = canceled
            self.duplicate = duplicate
            self.fraudulent = fraudulent
            self.merchandiseNotAsDescribed = merchandiseNotAsDescribed
            self.noValidAuthorization = noValidAuthorization
            self.notReceived = notReceived
            self.other = other
            self.serviceNotAsDescribed = serviceNotAsDescribed
        }
    }
}

extension Stripe.IssuingDisputeEvidence.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "duplicate": .duplicate
            case "fraudulent": .fraudulent
            case "merchandise_not_as_described": .merchandiseNotAsDescribed
            case "no_valid_authorization": .noValidAuthorization
            case "not_received": .notReceived
            case "other": .other
            case "service_not_as_described": .serviceNotAsDescribed
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .duplicate: "duplicate"
        case .fraudulent: "fraudulent"
        case .merchandiseNotAsDescribed: "merchandise_not_as_described"
        case .noValidAuthorization: "no_valid_authorization"
        case .notReceived: "not_received"
        case .other: "other"
        case .serviceNotAsDescribed: "service_not_as_described"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.IssuingDisputeEvidence {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case duplicate
        case fraudulent
        case merchandiseNotAsDescribed
        case noValidAuthorization
        case notReceived
        case other
        case serviceNotAsDescribed
        case otherValue(String)
    }
}
