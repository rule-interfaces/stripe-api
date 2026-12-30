public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductResourceTaxAssociationTransactionAttempts: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var status: String
        public var committed: Stripe.TaxProductResourceTaxAssociationTransactionAttemptsResourceCommitted?
        public var errored: Stripe.TaxProductResourceTaxAssociationTransactionAttemptsResourceErrored?

        public init(
            source: String,
            status: String,
            committed: Stripe.TaxProductResourceTaxAssociationTransactionAttemptsResourceCommitted? = nil,
            errored: Stripe.TaxProductResourceTaxAssociationTransactionAttemptsResourceErrored? = nil
        ) {
            self.source = source
            self.status = status
            self.committed = committed
            self.errored = errored
        }
    }
}
