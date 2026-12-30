public import Stripe_Contracts_6
public import Stripe_Types

extension Stripe.Path {
    public struct PaymentRecords: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var paymentRecords: Stripe.Path.PaymentRecords { .init(contract: contract) }
}

extension Stripe.Path.PaymentRecords {
    public func list(
        createdAfter: Int64? = nil,
        createdBefore: Int64? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.PaymentRecords.Reply.List {
        try await self.contract.paymentRecords.list(
            StripeContracts6.PaymentRecords.Request.ListQuery(
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter
            )
        )
    }
}
