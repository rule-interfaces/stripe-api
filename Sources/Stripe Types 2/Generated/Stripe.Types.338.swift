public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupAttemptPaymentMethodDetailsCardChecks: Hashable, Sendable, JSON.Coded {
        public var addressLine1Check: String?
        public var addressPostalCodeCheck: String?
        public var cvcCheck: String?

        public init(addressLine1Check: String? = nil, addressPostalCodeCheck: String? = nil, cvcCheck: String? = nil) {
            self.addressLine1Check = addressLine1Check
            self.addressPostalCodeCheck = addressPostalCodeCheck
            self.cvcCheck = cvcCheck
        }
    }
}
