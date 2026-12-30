public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordPaynow: Hashable, Sendable, JSON.Coded {
        public var location: String?
        public var reader: String?
        public var reference: String?

        public init(location: String? = nil, reader: String? = nil, reference: String? = nil) {
            self.location = location
            self.reader = reader
            self.reference = reference
        }
    }
}
