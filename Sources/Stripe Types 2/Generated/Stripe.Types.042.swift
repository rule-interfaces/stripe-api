public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodAcssDebit: Hashable, Sendable, JSON.Coded {
        public var bankName: String?
        public var fingerprint: String?
        public var institutionNumber: String?
        public var last4: String?
        public var transitNumber: String?

        public init(bankName: String? = nil, fingerprint: String? = nil, institutionNumber: String? = nil, last4: String? = nil, transitNumber: String? = nil) {
            self.bankName = bankName
            self.fingerprint = fingerprint
            self.institutionNumber = institutionNumber
            self.last4 = last4
            self.transitNumber = transitNumber
        }
    }
}
