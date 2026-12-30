public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsCardPresent: Hashable, Sendable, JSON.Coded {
        public var captureMethod: Stripe.PaymentMethodOptionsCardPresent.CaptureMethod?
        public var requestExtendedAuthorization: Bool?
        public var requestIncrementalAuthorizationSupport: Bool?
        public var routing: Stripe.PaymentMethodOptionsCardPresentRouting?

        public init(
            captureMethod: Stripe.PaymentMethodOptionsCardPresent.CaptureMethod? = nil,
            requestExtendedAuthorization: Bool? = nil,
            requestIncrementalAuthorizationSupport: Bool? = nil,
            routing: Stripe.PaymentMethodOptionsCardPresentRouting? = nil
        ) {
            self.captureMethod = captureMethod
            self.requestExtendedAuthorization = requestExtendedAuthorization
            self.requestIncrementalAuthorizationSupport = requestIncrementalAuthorizationSupport
            self.routing = routing
        }
    }
}

extension Stripe.PaymentMethodOptionsCardPresent.CaptureMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual": .manual
            case "manual_preferred": .manualPreferred
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "manual"
        case .manualPreferred: "manual_preferred"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodOptionsCardPresent {
    public enum CaptureMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case manualPreferred
        case other(String)
    }
}
