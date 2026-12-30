public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.TestHelpers {
    public struct TestClocks: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers {
    public var testClocks: Stripe.Path.TestHelpers.TestClocks { .init(contract: contract) }
}

extension Stripe.Path.TestHelpers.TestClocks {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.TestHelpers.TestClocks.Reply.List {
        try await self.contract.testHelpers.testClocks.list(
            StripeContracts9.TestHelpers.TestClocks.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        frozenTime: Int64,
        customer: String? = nil,
        expand: [String]? = nil,
        name: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TestHelpersTestClock {
        try await self.contract.testHelpers.testClocks.create(
            StripeContracts9.TestHelpers.TestClocks.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.TestClocks.Request.Create(frozenTime: frozenTime, customer: customer, expand: expand, name: name)
        )
    }
}
