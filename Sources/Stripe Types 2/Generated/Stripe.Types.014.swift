public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalBusinessProfile: Hashable, Sendable, JSON.Coded {
        public var headline: String?
        public var privacyPolicyUrl: String?
        public var termsOfServiceUrl: String?

        public init(headline: String? = nil, privacyPolicyUrl: String? = nil, termsOfServiceUrl: String? = nil) {
            self.headline = headline
            self.privacyPolicyUrl = privacyPolicyUrl
            self.termsOfServiceUrl = termsOfServiceUrl
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalLoginPage: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var url: String?

        public init(enabled: Bool, url: String? = nil) {
            self.enabled = enabled
            self.url = url
        }
    }
}
