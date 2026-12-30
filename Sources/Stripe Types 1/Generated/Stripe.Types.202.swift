public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionRedirectToUrl: Hashable, Sendable, JSON.Coded {
        public var returnUrl: String?
        public var url: String?

        public init(returnUrl: String? = nil, url: String? = nil) {
            self.returnUrl = returnUrl
            self.url = url
        }
    }
}
