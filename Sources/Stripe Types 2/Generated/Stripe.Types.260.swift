public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentNextActionRedirectToUrl: Hashable, Sendable, JSON.Coded {
        public var returnUrl: String?
        public var url: String?

        public init(returnUrl: String? = nil, url: String? = nil) {
            self.returnUrl = returnUrl
            self.url = url
        }
    }
}
