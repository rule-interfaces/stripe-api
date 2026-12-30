public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodNaverPay: Hashable, Sendable, JSON.Coded {
        public var funding: Stripe.PaymentMethodNaverPay.Funding
        public var buyerId: String?

        public init(funding: Stripe.PaymentMethodNaverPay.Funding, buyerId: String? = nil) {
            self.funding = funding
            self.buyerId = buyerId
        }
    }
}

extension Stripe.PaymentMethodNaverPay.Funding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card": .card
            case "points": .points
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "card"
        case .points: "points"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodNaverPay {
    public enum Funding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case points
        case other(String)
    }
}
