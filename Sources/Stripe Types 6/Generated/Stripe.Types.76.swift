public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceSetReaderDisplayAction: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.TerminalReaderReaderResourceSetReaderDisplayAction.TypeValue
        public var cart: Stripe.TerminalReaderReaderResourceCart?

        public init(cart: Stripe.TerminalReaderReaderResourceCart? = nil) {
            self.cart = cart
            self.type = .cart
        }

        private init(type: Stripe.TerminalReaderReaderResourceSetReaderDisplayAction.TypeValue, cart: Stripe.TerminalReaderReaderResourceCart?) {
            self.type = type
            self.cart = cart
        }
    }
}

extension Stripe.TerminalReaderReaderResourceSetReaderDisplayAction.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.TerminalReaderReaderResourceSetReaderDisplayAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cart
    }
}
