public import Stripe_Calls_1
import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path {
    public struct TaxCode: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path {
    public func taxCode(_ id: String) -> Stripe.Path.TaxCode { .init(contract: contract, id: id) }
}

extension Stripe.Path.TaxCode {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TaxCode {
        try await self.contract.taxCodes.get(id: self.id, StripeContracts8.TaxCodes.Request.GetQuery(expand: expand))
    }
}
