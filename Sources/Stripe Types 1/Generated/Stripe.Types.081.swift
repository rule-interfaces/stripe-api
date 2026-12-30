public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransactionTreasury: Hashable, Sendable, JSON.Coded {
        public var receivedCredit: String?
        public var receivedDebit: String?

        public init(receivedCredit: String? = nil, receivedDebit: String? = nil) {
            self.receivedCredit = receivedCredit
            self.receivedDebit = receivedDebit
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandateMultiUse: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?

        public init(amount: Int64? = nil, currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil) {
            self.amount = amount
            self.currency = currency
        }
    }
}
