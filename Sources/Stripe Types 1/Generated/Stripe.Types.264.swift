public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures: Hashable, Sendable, JSON.Coded {
        public var paymentMethodAllowRedisplayFilters: [Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodAllowRedisplayFilters]?
        public var paymentMethodRedisplay: Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodRedisplay?
        public var paymentMethodRemove: Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodRemove?
        public var paymentMethodSave: Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodSave?
        public var paymentMethodSaveAllowRedisplayOverride: Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodSaveAllowRedisplayOverride?

        public init(
            paymentMethodAllowRedisplayFilters: [Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodAllowRedisplayFilters]? = nil,
            paymentMethodRedisplay: Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodRedisplay? = nil,
            paymentMethodRemove: Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodRemove? = nil,
            paymentMethodSave: Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodSave? = nil,
            paymentMethodSaveAllowRedisplayOverride: Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodSaveAllowRedisplayOverride? = nil
        ) {
            self.paymentMethodAllowRedisplayFilters = paymentMethodAllowRedisplayFilters
            self.paymentMethodRedisplay = paymentMethodRedisplay
            self.paymentMethodRemove = paymentMethodRemove
            self.paymentMethodSave = paymentMethodSave
            self.paymentMethodSaveAllowRedisplayOverride = paymentMethodSaveAllowRedisplayOverride
        }
    }
}

extension Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodAllowRedisplayFilters {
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

extension Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodRedisplay {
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

extension Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodRemove {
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

extension Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodSave {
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

extension Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures.PaymentMethodSaveAllowRedisplayOverride {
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

extension Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures {
    public enum PaymentMethodAllowRedisplayFilters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case limited
        case unspecified
        case other(String)
    }
}

extension Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures {
    public enum PaymentMethodRedisplay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures {
    public enum PaymentMethodRemove: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures {
    public enum PaymentMethodSave: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension Stripe.CustomerSessionResourceComponentsResourceMobilePaymentElementResourceFeatures {
    public enum PaymentMethodSaveAllowRedisplayOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case limited
        case unspecified
        case other(String)
    }
}
