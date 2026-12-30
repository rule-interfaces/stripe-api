public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourceProcessorDetails: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.PaymentsPrimitivesPaymentRecordsResourceProcessorDetails.TypeValue
        public var custom: Stripe.PaymentsPrimitivesPaymentRecordsResourceProcessorDetailsResourceCustomDetails?

        public init(custom: Stripe.PaymentsPrimitivesPaymentRecordsResourceProcessorDetailsResourceCustomDetails? = nil) {
            self.custom = custom
            self.type = .custom
        }

        private init(type: Stripe.PaymentsPrimitivesPaymentRecordsResourceProcessorDetails.TypeValue, custom: Stripe.PaymentsPrimitivesPaymentRecordsResourceProcessorDetailsResourceCustomDetails?) {
            self.type = type
            self.custom = custom
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourceProcessorDetails.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourceProcessorDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
