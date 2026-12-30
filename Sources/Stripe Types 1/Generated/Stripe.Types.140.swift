public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerTaxLocation: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var source: Stripe.CustomerTaxLocation.Source
        public var state: String?

        public init(country: String, source: Stripe.CustomerTaxLocation.Source, state: String? = nil) {
            self.country = country
            self.source = source
            self.state = state
        }
    }
}

extension Stripe.CustomerTaxLocation.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "billing_address": .billingAddress
            case "ip_address": .ipAddress
            case "payment_method": .paymentMethod
            case "shipping_destination": .shippingDestination
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billingAddress: "billing_address"
        case .ipAddress: "ip_address"
        case .paymentMethod: "payment_method"
        case .shippingDestination: "shipping_destination"
        case .other(let value): value
        }
    }
}

extension Stripe.CustomerTaxLocation {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billingAddress
        case ipAddress
        case paymentMethod
        case shippingDestination
        case other(String)
    }
}
