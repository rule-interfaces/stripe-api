public import Stripe_Calls_1
import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path {
    public struct File: Sendable {
        package let contract: StripeContracts.API
        package let file: String
    }
}

extension Stripe.Path {
    public func file(_ file: String) -> Stripe.Path.File { .init(contract: contract, file: file) }
}

extension Stripe.Path.File {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.File {
        try await self.contract.files.get(file: self.file, StripeContracts4.Files.Request.GetQuery(expand: expand))
    }
}
