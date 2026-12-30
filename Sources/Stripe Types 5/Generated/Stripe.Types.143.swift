public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundNextActionDisplayDetails: Hashable, Sendable, JSON.Coded {
        public var emailSent: Stripe.EmailSent
        public var expiresAt: Int64

        public init(emailSent: Stripe.EmailSent, expiresAt: Int64) {
            self.emailSent = emailSent
            self.expiresAt = expiresAt
        }
    }
}
