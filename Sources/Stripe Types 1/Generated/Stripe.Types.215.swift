public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationRefunded: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var reason: Stripe.InsightsResourcesPaymentEvaluationRefunded.Reason

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, reason: Stripe.InsightsResourcesPaymentEvaluationRefunded.Reason) {
            self.amount = amount
            self.currency = currency
            self.reason = reason
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationRefunded.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "duplicate": .duplicate
            case "fraudulent": .fraudulent
            case "other": .other
            case "requested_by_customer": .requestedByCustomer
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .duplicate: "duplicate"
        case .fraudulent: "fraudulent"
        case .other: "other"
        case .requestedByCustomer: "requested_by_customer"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationRefunded {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case duplicate
        case fraudulent
        case other
        case requestedByCustomer
        case otherValue(String)
    }
}
