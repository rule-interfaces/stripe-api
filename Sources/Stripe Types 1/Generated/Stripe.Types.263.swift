public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSessionResourceComponentsResourceCustomerSheetResourceFeatures: Hashable, Sendable, JSON.Coded {
        public var paymentMethodAllowRedisplayFilters: [Stripe.CustomerSessionResourceComponentsResourceCustomerSheetResourceFeatures.PaymentMethodAllowRedisplayFilters]?
        public var paymentMethodRemove: Stripe.CustomerSessionResourceComponentsResourceCustomerSheetResourceFeatures.PaymentMethodRemove?

        public init(
            paymentMethodAllowRedisplayFilters: [Stripe.CustomerSessionResourceComponentsResourceCustomerSheetResourceFeatures.PaymentMethodAllowRedisplayFilters]? = nil,
            paymentMethodRemove: Stripe.CustomerSessionResourceComponentsResourceCustomerSheetResourceFeatures.PaymentMethodRemove? = nil
        ) {
            self.paymentMethodAllowRedisplayFilters = paymentMethodAllowRedisplayFilters
            self.paymentMethodRemove = paymentMethodRemove
        }
    }
}

extension Stripe.CustomerSessionResourceComponentsResourceCustomerSheetResourceFeatures.PaymentMethodAllowRedisplayFilters {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "limited": .limited
            case "unspecified": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .limited: "limited"
        case .unspecified: "unspecified"
        case .other(let value): value
        }
    }
}

extension Stripe.CustomerSessionResourceComponentsResourceCustomerSheetResourceFeatures.PaymentMethodRemove {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension Stripe.CustomerSessionResourceComponentsResourceCustomerSheetResourceFeatures {
    public enum PaymentMethodAllowRedisplayFilters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case limited
        case unspecified
        case other(String)
    }
}

extension Stripe.CustomerSessionResourceComponentsResourceCustomerSheetResourceFeatures {
    public enum PaymentMethodRemove: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}
