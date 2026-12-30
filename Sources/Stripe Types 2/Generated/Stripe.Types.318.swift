public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodAlmaDetailsResourceInstallments: Hashable, Sendable, JSON.Coded {
        public var count: Int64

        public init(count: Int64) {
            self.count = count
        }
    }
}
