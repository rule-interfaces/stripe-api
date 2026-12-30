public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputePaymentMethodDetailsAmazonPay: Hashable, Sendable, JSON.Coded {
        public var disputeType: Stripe.DisputePaymentMethodDetailsAmazonPay.DisputeType?

        public init(disputeType: Stripe.DisputePaymentMethodDetailsAmazonPay.DisputeType? = nil) {
            self.disputeType = disputeType
        }
    }
}

extension Stripe.DisputePaymentMethodDetailsAmazonPay.DisputeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "chargeback": .chargeback
            case "claim": .claim
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chargeback: "chargeback"
        case .claim: "claim"
        case .other(let value): value
        }
    }
}

extension Stripe.DisputePaymentMethodDetailsAmazonPay {
    public enum DisputeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargeback
        case claim
        case other(String)
    }
}
