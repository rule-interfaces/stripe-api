public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReserveTransaction: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public let object: Stripe.ReserveTransaction.Object
        public var description: String?

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, id: String, description: String? = nil) {
            self.amount = amount
            self.currency = currency
            self.id = id
            self.description = description
            self.object = .reserveTransaction
        }

        private init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, id: String, object: Stripe.ReserveTransaction.Object, description: String?) {
            self.amount = amount
            self.currency = currency
            self.id = id
            self.object = object
            self.description = description
        }
    }
}

extension Stripe.ReserveTransaction.Object {
    public var description: String { rawValue }
}

extension Stripe.ReserveTransaction {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reserveTransaction = "reserve_transaction"
    }
}
