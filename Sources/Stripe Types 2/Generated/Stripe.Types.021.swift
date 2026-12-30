public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionSavedPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var allowRedisplayFilters: [Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions.AllowRedisplayFilters]?
        public var paymentMethodRemove: Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions.PaymentMethodRemove?
        public var paymentMethodSave: Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions.PaymentMethodSave?

        public init(
            allowRedisplayFilters: [Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions.AllowRedisplayFilters]? = nil,
            paymentMethodRemove: Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions.PaymentMethodRemove? = nil,
            paymentMethodSave: Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions.PaymentMethodSave? = nil
        ) {
            self.allowRedisplayFilters = allowRedisplayFilters
            self.paymentMethodRemove = paymentMethodRemove
            self.paymentMethodSave = paymentMethodSave
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions.AllowRedisplayFilters {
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

extension Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions.PaymentMethodRemove {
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

extension Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions.PaymentMethodSave {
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

extension Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions {
    public enum AllowRedisplayFilters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case limited
        case unspecified
        case other(String)
    }
}

extension Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions {
    public enum PaymentMethodRemove: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension Stripe.PaymentPagesCheckoutSessionSavedPaymentMethodOptions {
    public enum PaymentMethodSave: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}
