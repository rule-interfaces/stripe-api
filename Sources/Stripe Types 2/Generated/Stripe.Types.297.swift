public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopupResourceUsBankAccount: Hashable, Sendable, JSON.Coded {
        public let network: Stripe.TopupResourceUsBankAccount.Network

        public init() {
            self.network = .ach
        }

        private init(network: Stripe.TopupResourceUsBankAccount.Network) {
            self.network = network
        }
    }
}

extension Stripe.TopupResourceUsBankAccount.Network {
    public var description: String { rawValue }
}

extension Stripe.TopupResourceUsBankAccount {
    public enum Network: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ach
    }
}
