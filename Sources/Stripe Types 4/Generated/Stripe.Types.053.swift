public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputePaymentMethodDetails: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.DisputePaymentMethodDetails.TypeValue
        public var amazonPay: Stripe.DisputePaymentMethodDetailsAmazonPay?
        public var card: Stripe.DisputePaymentMethodDetailsCard?
        public var klarna: Stripe.DisputePaymentMethodDetailsKlarna?
        public var paypal: Stripe.DisputePaymentMethodDetailsPaypal?

        public init(
            type: Stripe.DisputePaymentMethodDetails.TypeValue,
            amazonPay: Stripe.DisputePaymentMethodDetailsAmazonPay? = nil,
            card: Stripe.DisputePaymentMethodDetailsCard? = nil,
            klarna: Stripe.DisputePaymentMethodDetailsKlarna? = nil,
            paypal: Stripe.DisputePaymentMethodDetailsPaypal? = nil
        ) {
            self.type = type
            self.amazonPay = amazonPay
            self.card = card
            self.klarna = klarna
            self.paypal = paypal
        }
    }
}

extension Stripe.DisputePaymentMethodDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amazon_pay": .amazonPay
            case "card": .card
            case "klarna": .klarna
            case "paypal": .paypal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazonPay: "amazon_pay"
        case .card: "card"
        case .klarna: "klarna"
        case .paypal: "paypal"
        case .other(let value): value
        }
    }
}

extension Stripe.DisputePaymentMethodDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonPay
        case card
        case klarna
        case paypal
        case other(String)
    }
}
