public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsWechatPay: Hashable, Sendable, JSON.Coded {
        public var appId: String?
        public var client: Stripe.PaymentMethodOptionsWechatPay.Client?
        public var setupFutureUsage: String?

        public init(appId: String? = nil, client: Stripe.PaymentMethodOptionsWechatPay.Client? = nil, setupFutureUsage: String? = nil) {
            self.appId = appId
            self.client = client
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.PaymentMethodOptionsWechatPay.Client {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "android": .android
            case "ios": .ios
            case "web": .web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "android"
        case .ios: "ios"
        case .web: "web"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodOptionsWechatPay {
    public enum Client: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ios
        case web
        case other(String)
    }
}
