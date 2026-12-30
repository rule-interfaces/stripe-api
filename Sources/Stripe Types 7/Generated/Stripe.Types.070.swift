public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodSepaDebit: Hashable, Sendable, JSON.Coded {
        public var bankCode: String?
        public var branchCode: String?
        public var country: String?
        public var fingerprint: String?
        public var generatedFrom: Stripe.SepaDebitGeneratedFrom?
        public var last4: String?

        public init(bankCode: String? = nil, branchCode: String? = nil, country: String? = nil, fingerprint: String? = nil, generatedFrom: Stripe.SepaDebitGeneratedFrom? = nil, last4: String? = nil) {
            self.bankCode = bankCode
            self.branchCode = branchCode
            self.country = country
            self.fingerprint = fingerprint
            self.generatedFrom = generatedFrom
            self.last4 = last4
        }
    }
}
