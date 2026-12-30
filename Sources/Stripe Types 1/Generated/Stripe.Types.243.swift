public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPrivatePaymentMethodsCardDetailsApiResourceEnterpriseFeaturesIncrementalAuthorizationIncrementalAuthorization: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.PaymentFlowsPrivatePaymentMethodsCardDetailsApiResourceEnterpriseFeaturesIncrementalAuthorizationIncrementalAuthorization.Status

        public init(status: Stripe.PaymentFlowsPrivatePaymentMethodsCardDetailsApiResourceEnterpriseFeaturesIncrementalAuthorizationIncrementalAuthorization.Status) {
            self.status = status
        }
    }
}

extension Stripe.PaymentFlowsPrivatePaymentMethodsCardDetailsApiResourceEnterpriseFeaturesIncrementalAuthorizationIncrementalAuthorization.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsPrivatePaymentMethodsCardDetailsApiResourceEnterpriseFeaturesIncrementalAuthorizationIncrementalAuthorization {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case unavailable
        case other(String)
    }
}
