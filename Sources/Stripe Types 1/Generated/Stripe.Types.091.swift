public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountAnnualRevenue: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var fiscalYearEnd: String?

        public init(amount: Int64? = nil, currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil, fiscalYearEnd: String? = nil) {
            self.amount = amount
            self.currency = currency
            self.fiscalYearEnd = fiscalYearEnd
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountMonthlyEstimatedRevenue: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>) {
            self.amount = amount
            self.currency = currency
        }
    }
}
