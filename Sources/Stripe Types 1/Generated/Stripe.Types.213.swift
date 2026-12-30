public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationDisputeOpened: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var reason: Stripe.InsightsResourcesPaymentEvaluationDisputeOpened.Reason

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, reason: Stripe.InsightsResourcesPaymentEvaluationDisputeOpened.Reason) {
            self.amount = amount
            self.currency = currency
            self.reason = reason
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationDisputeOpened.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_not_available": .accountNotAvailable
            case "credit_not_processed": .creditNotProcessed
            case "customer_initiated": .customerInitiated
            case "duplicate": .duplicate
            case "fraudulent": .fraudulent
            case "general": .general
            case "noncompliant": .noncompliant
            case "product_not_received": .productNotReceived
            case "product_unacceptable": .productUnacceptable
            case "subscription_canceled": .subscriptionCanceled
            case "unrecognized": .unrecognized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountNotAvailable: "account_not_available"
        case .creditNotProcessed: "credit_not_processed"
        case .customerInitiated: "customer_initiated"
        case .duplicate: "duplicate"
        case .fraudulent: "fraudulent"
        case .general: "general"
        case .noncompliant: "noncompliant"
        case .productNotReceived: "product_not_received"
        case .productUnacceptable: "product_unacceptable"
        case .subscriptionCanceled: "subscription_canceled"
        case .unrecognized: "unrecognized"
        case .other(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationDisputeOpened {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountNotAvailable
        case creditNotProcessed
        case customerInitiated
        case duplicate
        case fraudulent
        case general
        case noncompliant
        case productNotReceived
        case productUnacceptable
        case subscriptionCanceled
        case unrecognized
        case other(String)
    }
}
