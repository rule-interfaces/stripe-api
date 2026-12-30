public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionWechatPayRedirectToIosApp: Hashable, Sendable, JSON.Coded {
        public var nativeUrl: String

        public init(nativeUrl: String) {
            self.nativeUrl = nativeUrl
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsAffirm: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?
        public var preferredLocale: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, preferredLocale: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.preferredLocale = preferredLocale
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
