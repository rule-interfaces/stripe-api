public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceTippingConfig: Hashable, Sendable, JSON.Coded {
        public var amountEligible: Int64?

        public init(amountEligible: Int64? = nil) {
            self.amountEligible = amountEligible
        }
    }
}
