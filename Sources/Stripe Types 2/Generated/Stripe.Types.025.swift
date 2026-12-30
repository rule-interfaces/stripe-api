public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeAchDebit: Hashable, Sendable, JSON.Coded {
        public var bankName: String?
        public var country: String?
        public var fingerprint: String?
        public var last4: String?
        public var routingNumber: String?
        public var type: String?

        public init(bankName: String? = nil, country: String? = nil, fingerprint: String? = nil, last4: String? = nil, routingNumber: String? = nil, type: String? = nil) {
            self.bankName = bankName
            self.country = country
            self.fingerprint = fingerprint
            self.last4 = last4
            self.routingNumber = routingNumber
            self.type = type
        }
    }
}
