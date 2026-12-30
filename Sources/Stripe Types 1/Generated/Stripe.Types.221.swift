public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundTransfersPaymentMethodDetailsFinancialAccount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let network: Stripe.OutboundTransfersPaymentMethodDetailsFinancialAccount.Network

        public init(id: String) {
            self.id = id
            self.network = .stripe
        }

        private init(id: String, network: Stripe.OutboundTransfersPaymentMethodDetailsFinancialAccount.Network) {
            self.id = id
            self.network = network
        }
    }
}

extension Stripe.OutboundTransfersPaymentMethodDetailsFinancialAccount.Network {
    public var description: String { rawValue }
}

extension Stripe.OutboundTransfersPaymentMethodDetailsFinancialAccount {
    public enum Network: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stripe
    }
}
