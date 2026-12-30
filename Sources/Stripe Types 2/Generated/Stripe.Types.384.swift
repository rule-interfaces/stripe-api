public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWalletResourceApplePay: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
