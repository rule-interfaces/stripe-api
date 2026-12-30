public import Byte
public import Stripe_Calls_1
import Stripe_Contracts_6
public import Stripe_Types

extension Stripe.Path.Quote {
    public struct Pdf: Sendable {
        package let contract: StripeContracts.API
        package let quote: String
    }
}

extension Stripe.Path.Quote {
    public var pdf: Stripe.Path.Quote.Pdf { .init(contract: contract, quote: quote) }
}

extension Stripe.Path.Quote.Pdf {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> [Byte] {
        try await self.contract.quotes.pdf.get(quote: self.quote, StripeContracts6.Quotes.Pdf.Request.GetQuery(expand: expand))
    }
}
