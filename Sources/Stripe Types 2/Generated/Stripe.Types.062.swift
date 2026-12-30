public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourceAmount: Hashable, Sendable, JSON.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var value: Int64

        public init(currency: Coder::Coder.Text<ISO.`4217`.Code>, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourceCustomerDetails: Hashable, Sendable, JSON.Coded {
        public var customer: String?
        public var email: String?
        public var name: String?
        public var phone: String?

        public init(customer: String? = nil, email: String? = nil, name: String? = nil, phone: String? = nil) {
            self.customer = customer
            self.email = email
            self.name = name
            self.phone = phone
        }
    }
}
