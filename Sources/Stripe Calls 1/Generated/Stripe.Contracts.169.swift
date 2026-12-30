import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Tax.Associations {
    public struct Find: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Tax.Associations {
    public var find: Stripe.Path.Tax.Associations.Find { .init(contract: contract) }
}

extension Stripe.Path.Tax.Associations.Find {
    public func get(paymentIntent: String, expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TaxAssociation {
        try await self.contract.tax.associations.find.get(StripeContracts8.Tax.Associations.Find.Request.GetQuery(paymentIntent: paymentIntent, expand: expand))
    }
}
