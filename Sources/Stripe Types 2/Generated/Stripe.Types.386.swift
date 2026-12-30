public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodKlarnaDetailsResourcePayerDetailsResourcePayerDetailsAddress: Hashable, Sendable, JSON.Coded {
        public var country: String?

        public init(country: String? = nil) {
            self.country = country
        }
    }
}
