public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalCustomerUpdate: Hashable, Sendable, JSON.Coded {
        public var allowedUpdates: [Stripe.PortalCustomerUpdate.AllowedUpdates]
        public var enabled: Bool

        public init(allowedUpdates: [Stripe.PortalCustomerUpdate.AllowedUpdates], enabled: Bool) {
            self.allowedUpdates = allowedUpdates
            self.enabled = enabled
        }
    }
}

extension Stripe.PortalCustomerUpdate.AllowedUpdates {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "address": .address
            case "email": .email
            case "name": .name
            case "phone": .phone
            case "shipping": .shipping
            case "tax_id": .taxId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .address: "address"
        case .email: "email"
        case .name: "name"
        case .phone: "phone"
        case .shipping: "shipping"
        case .taxId: "tax_id"
        case .other(let value): value
        }
    }
}

extension Stripe.PortalCustomerUpdate {
    public enum AllowedUpdates: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case address
        case email
        case name
        case phone
        case shipping
        case taxId
        case other(String)
    }
}
