public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodAuBecsDebit: Hashable, Sendable, JSON.Coded {
        public var bsbNumber: String?
        public var fingerprint: String?
        public var last4: String?

        public init(bsbNumber: String? = nil, fingerprint: String? = nil, last4: String? = nil) {
            self.bsbNumber = bsbNumber
            self.fingerprint = fingerprint
            self.last4 = last4
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodBacsDebit: Hashable, Sendable, JSON.Coded {
        public var fingerprint: String?
        public var last4: String?
        public var sortCode: String?

        public init(fingerprint: String? = nil, last4: String? = nil, sortCode: String? = nil) {
            self.fingerprint = fingerprint
            self.last4 = last4
            self.sortCode = sortCode
        }
    }
}
