public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourceRequiresAttention: Hashable, Sendable, JSON.Coded {
        public var failedInvoiceFinalization: Stripe.SubscriptionsResourceFailedInvoiceFinalization
        public let reason: Stripe.SubscriptionsResourceRequiresAttention.Reason

        public init(failedInvoiceFinalization: Stripe.SubscriptionsResourceFailedInvoiceFinalization) {
            self.failedInvoiceFinalization = failedInvoiceFinalization
            self.reason = .failedInvoiceFinalization
        }

        private init(failedInvoiceFinalization: Stripe.SubscriptionsResourceFailedInvoiceFinalization, reason: Stripe.SubscriptionsResourceRequiresAttention.Reason) {
            self.failedInvoiceFinalization = failedInvoiceFinalization
            self.reason = reason
        }
    }
}

extension Stripe.SubscriptionsResourceRequiresAttention.Reason {
    public var description: String { rawValue }
}

extension Stripe.SubscriptionsResourceRequiresAttention {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failedInvoiceFinalization = "failed_invoice_finalization"
    }
}
