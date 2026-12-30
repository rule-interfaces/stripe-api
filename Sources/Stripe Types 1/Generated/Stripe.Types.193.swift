public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionAlipayHandleRedirect: Hashable, Sendable, JSON.Coded {
        public var nativeData: String?
        public var nativeUrl: String?
        public var returnUrl: String?
        public var url: String?

        public init(nativeData: String? = nil, nativeUrl: String? = nil, returnUrl: String? = nil, url: String? = nil) {
            self.nativeData = nativeData
            self.nativeUrl = nativeUrl
            self.returnUrl = returnUrl
            self.url = url
        }
    }
}
