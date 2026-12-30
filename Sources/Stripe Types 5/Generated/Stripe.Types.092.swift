public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCatalogImplEndpointsTrialOfferResourceTrialOfferDuration: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferDuration.TypeValue
        public var relative: Stripe.ProductCatalogImplEndpointsTrialOfferResourceRelativeDuration?

        public init(relative: Stripe.ProductCatalogImplEndpointsTrialOfferResourceRelativeDuration? = nil) {
            self.relative = relative
            self.type = .relative
        }

        private init(type: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferDuration.TypeValue, relative: Stripe.ProductCatalogImplEndpointsTrialOfferResourceRelativeDuration?) {
            self.type = type
            self.relative = relative
        }
    }
}

extension Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferDuration.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferDuration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case relative
    }
}
