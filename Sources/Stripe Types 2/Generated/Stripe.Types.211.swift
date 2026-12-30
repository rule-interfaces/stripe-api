public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionWechatPayRedirectToAndroidApp: Hashable, Sendable, JSON.Coded {
        public var appId: String
        public var nonceStr: String
        public var package: String
        public var partnerId: String
        public var prepayId: String
        public var sign: String
        public var timestamp: String

        public init(appId: String, nonceStr: String, package: String, partnerId: String, prepayId: String, sign: String, timestamp: String) {
            self.appId = appId
            self.nonceStr = nonceStr
            self.package = package
            self.partnerId = partnerId
            self.prepayId = prepayId
            self.sign = sign
            self.timestamp = timestamp
        }
    }
}
