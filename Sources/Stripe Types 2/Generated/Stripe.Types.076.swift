public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarReviewResourceSession: Hashable, Sendable, JSON.Coded {
        public var browser: String?
        public var device: String?
        public var platform: String?
        public var version: String?

        public init(browser: String? = nil, device: String? = nil, platform: String? = nil, version: String? = nil) {
            self.browser = browser
            self.device = device
            self.platform = platform
            self.version = version
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigmaScheduledQueryRunError: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}
