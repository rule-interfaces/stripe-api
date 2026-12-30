public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceivedPaymentMethodDetailsFinancialAccount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let network: Stripe.ReceivedPaymentMethodDetailsFinancialAccount.Network

        public init(id: String) {
            self.id = id
            self.network = .stripe
        }

        private init(id: String, network: Stripe.ReceivedPaymentMethodDetailsFinancialAccount.Network) {
            self.id = id
            self.network = network
        }
    }
}

extension Stripe.ReceivedPaymentMethodDetailsFinancialAccount.Network {
    public var description: String { rawValue }
}

extension Stripe.ReceivedPaymentMethodDetailsFinancialAccount {
    public enum Network: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stripe
    }
}
