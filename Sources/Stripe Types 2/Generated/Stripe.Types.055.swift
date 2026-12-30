public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodPix: Hashable, Sendable, JSON.Coded {
        public var fingerprint: String?

        public init(fingerprint: String? = nil) {
            self.fingerprint = fingerprint
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodSofort: Hashable, Sendable, JSON.Coded {
        public var country: String?

        public init(country: String? = nil) {
            self.country = country
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodUpi: Hashable, Sendable, JSON.Coded {
        public var vpa: String?

        public init(vpa: String? = nil) {
            self.vpa = vpa
        }
    }
}
