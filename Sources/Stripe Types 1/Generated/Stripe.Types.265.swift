public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures: Hashable, Sendable, JSON.Coded {
        public var paymentMethodAllowRedisplayFilters: [Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodAllowRedisplayFilters]
        public var paymentMethodRedisplay: Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodRedisplay
        public var paymentMethodRemove: Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodRemove
        public var paymentMethodSave: Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodSave
        public var paymentMethodRedisplayLimit: Int64?
        public var paymentMethodSaveUsage: Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodSaveUsage?

        public init(
            paymentMethodAllowRedisplayFilters: [Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodAllowRedisplayFilters],
            paymentMethodRedisplay: Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodRedisplay,
            paymentMethodRemove: Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodRemove,
            paymentMethodSave: Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodSave,
            paymentMethodRedisplayLimit: Int64? = nil,
            paymentMethodSaveUsage: Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodSaveUsage? = nil
        ) {
            self.paymentMethodAllowRedisplayFilters = paymentMethodAllowRedisplayFilters
            self.paymentMethodRedisplay = paymentMethodRedisplay
            self.paymentMethodRemove = paymentMethodRemove
            self.paymentMethodSave = paymentMethodSave
            self.paymentMethodRedisplayLimit = paymentMethodRedisplayLimit
            self.paymentMethodSaveUsage = paymentMethodSaveUsage
        }
    }
}

extension Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodAllowRedisplayFilters {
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

extension Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodRedisplay {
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

extension Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodRemove {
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

extension Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodSave {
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

extension Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures.PaymentMethodSaveUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off_session": .offSession
            case "on_session": .onSession
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .offSession: "off_session"
        case .onSession: "on_session"
        case .other(let value): value
        }
    }
}

extension Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures {
    public enum PaymentMethodAllowRedisplayFilters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case limited
        case unspecified
        case other(String)
    }
}

extension Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures {
    public enum PaymentMethodRedisplay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures {
    public enum PaymentMethodRemove: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures {
    public enum PaymentMethodSave: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension Stripe.CustomerSessionResourceComponentsResourcePaymentElementResourceFeatures {
    public enum PaymentMethodSaveUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case offSession
        case onSession
        case other(String)
    }
}
