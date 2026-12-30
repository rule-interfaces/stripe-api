public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionKonbiniFamilymart: Hashable, Sendable, JSON.Coded {
        public var paymentCode: String
        public var confirmationNumber: String?

        public init(paymentCode: String, confirmationNumber: String? = nil) {
            self.paymentCode = paymentCode
            self.confirmationNumber = confirmationNumber
        }
    }
}
