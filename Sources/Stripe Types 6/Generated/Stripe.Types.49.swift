public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCatalogImplEndpointsTrialOfferResourceTrialOfferEndBehavior: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferEndBehavior.TypeValue
        public var transition: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTransition?

        public init(transition: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTransition? = nil) {
            self.transition = transition
            self.type = .transition
        }

        private init(type: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferEndBehavior.TypeValue, transition: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTransition?) {
            self.type = type
            self.transition = transition
        }
    }
}

extension Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferEndBehavior.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferEndBehavior {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transition
    }
}
