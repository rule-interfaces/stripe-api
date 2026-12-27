public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe {
    /// Money Stripe sends from the account's balance to its bank account.
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Payout: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Payout>
        public var amount: Int64
        public var currency: Stripe.Currency
        public var status: Status
        public var arrivalDate: Int64
        public var created: Int64
        public var description: String? = nil
        public var statementDescriptor: String? = nil
    }
}
