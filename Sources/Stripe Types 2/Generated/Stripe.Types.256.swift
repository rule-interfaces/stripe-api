public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDomainResourcePaymentMethodStatusDetails: Hashable, Sendable, JSON.Coded {
        public var errorMessage: String

        public init(errorMessage: String) {
            self.errorMessage = errorMessage
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCatalogImplEndpointsTrialOfferResourceRelativeDuration: Hashable, Sendable, JSON.Coded {
        public var iterations: Int64

        public init(iterations: Int64) {
            self.iterations = iterations
        }
    }
}
