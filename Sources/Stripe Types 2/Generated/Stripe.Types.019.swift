public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionPermissions: Hashable, Sendable, JSON.Coded {
        public var updateShippingDetails: Stripe.PaymentPagesCheckoutSessionPermissions.UpdateShippingDetails?

        public init(updateShippingDetails: Stripe.PaymentPagesCheckoutSessionPermissions.UpdateShippingDetails? = nil) {
            self.updateShippingDetails = updateShippingDetails
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionPermissions.UpdateShippingDetails {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client_only": .clientOnly
            case "server_only": .serverOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientOnly: "client_only"
        case .serverOnly: "server_only"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionPermissions {
    public enum UpdateShippingDetails: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientOnly
        case serverOnly
        case other(String)
    }
}
