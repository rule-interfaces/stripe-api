public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductResourceTaxTransactionResourceReversal: Hashable, Sendable, JSON.Coded {
        public var originalTransaction: String?

        public init(originalTransaction: String? = nil) {
            self.originalTransaction = originalTransaction
        }
    }
}
