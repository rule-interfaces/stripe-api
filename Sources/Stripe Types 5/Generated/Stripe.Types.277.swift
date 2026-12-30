public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceCart: Hashable, Sendable, JSON.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var lineItems: [Stripe.TerminalReaderReaderResourceLineItem]
        public var total: Int64
        public var tax: Int64?

        public init(currency: Coder::Coder.Text<ISO.`4217`.Code>, lineItems: [Stripe.TerminalReaderReaderResourceLineItem], total: Int64, tax: Int64? = nil) {
            self.currency = currency
            self.lineItems = lineItems
            self.total = total
            self.tax = tax
        }
    }
}
