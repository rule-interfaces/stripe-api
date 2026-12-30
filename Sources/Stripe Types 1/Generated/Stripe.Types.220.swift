public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundPaymentsPaymentMethodDetailsFinancialAccount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let network: Stripe.OutboundPaymentsPaymentMethodDetailsFinancialAccount.Network

        public init(id: String) {
            self.id = id
            self.network = .stripe
        }

        private init(id: String, network: Stripe.OutboundPaymentsPaymentMethodDetailsFinancialAccount.Network) {
            self.id = id
            self.network = network
        }
    }
}

extension Stripe.OutboundPaymentsPaymentMethodDetailsFinancialAccount.Network {
    public var description: String { rawValue }
}

extension Stripe.OutboundPaymentsPaymentMethodDetailsFinancialAccount {
    public enum Network: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stripe
    }
}
