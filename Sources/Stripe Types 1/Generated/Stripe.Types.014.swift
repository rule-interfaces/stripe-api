public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExchangeRate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Stripe.ExchangeRate.Object
        public var rates: [String: Double]

        public init(id: String, rates: [String: Double]) {
            self.id = id
            self.rates = rates
            self.object = .exchangeRate
        }

        private init(id: String, object: Stripe.ExchangeRate.Object, rates: [String: Double]) {
            self.id = id
            self.object = object
            self.rates = rates
        }
    }
}

extension Stripe.ExchangeRate.Object {
    public var description: String { rawValue }
}

extension Stripe.ExchangeRate {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exchangeRate = "exchange_rate"
    }
}
