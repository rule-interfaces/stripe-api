public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceRedirectFlow: Hashable, Sendable, JSON.Coded {
        public var returnUrl: String
        public var status: String
        public var url: String
        public var failureReason: String?

        public init(returnUrl: String, status: String, url: String, failureReason: String? = nil) {
            self.returnUrl = returnUrl
            self.status = status
            self.url = url
            self.failureReason = failureReason
        }
    }
}
