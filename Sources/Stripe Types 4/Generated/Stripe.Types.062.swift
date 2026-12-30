public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForwardedResponseDetails: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var headers: [Stripe.ForwardedRequestHeader]
        public var status: Int64

        public init(body: String, headers: [Stripe.ForwardedRequestHeader], status: Int64) {
            self.body = body
            self.headers = headers
            self.status = status
        }
    }
}
