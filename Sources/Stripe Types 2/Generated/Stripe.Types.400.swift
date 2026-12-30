public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceLineItem: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var description: String
        public var quantity: Int64

        public init(amount: Int64, description: String, quantity: Int64) {
            self.amount = amount
            self.description = description
            self.quantity = quantity
        }
    }
}
