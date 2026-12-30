public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForwardedRequestDetails: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var headers: [Stripe.ForwardedRequestHeader]
        public let httpMethod: Stripe.ForwardedRequestDetails.HttpMethod

        public init(body: String, headers: [Stripe.ForwardedRequestHeader]) {
            self.body = body
            self.headers = headers
            self.httpMethod = .post
        }

        private init(body: String, headers: [Stripe.ForwardedRequestHeader], httpMethod: Stripe.ForwardedRequestDetails.HttpMethod) {
            self.body = body
            self.headers = headers
            self.httpMethod = httpMethod
        }
    }
}

extension Stripe.ForwardedRequestDetails.HttpMethod {
    public var description: String { rawValue }
}

extension Stripe.ForwardedRequestDetails {
    public enum HttpMethod: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case post = "POST"
    }
}
