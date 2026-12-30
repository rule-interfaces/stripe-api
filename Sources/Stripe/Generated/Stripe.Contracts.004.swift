public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_6

extension Stripe.Path.TestHelpers {
    public struct TestClock: Sendable {
        package let contract: StripeContracts.API
        package let testClock: String
    }
}

extension Stripe.Path.TestHelpers {
    public func testClock(_ testClock: String) -> Stripe.Path.TestHelpers.TestClock { .init(contract: contract, testClock: testClock) }
}

extension Stripe.Path.TestHelpers.TestClock {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TestHelpersTestClock {
        try await self.contract.testHelpers.testClocks.get(testClock: self.testClock, StripeContracts9.TestHelpers.TestClocks.Request.GetQuery(expand: expand))
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedTestHelpersTestClock { try await self.contract.testHelpers.testClocks.delete(testClock: self.testClock) }

    public func advance(frozenTime: Int64, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TestHelpersTestClock {
        try await self.contract.testHelpers.testClocks.advance(
            testClock: self.testClock,
            StripeContracts9.TestHelpers.TestClocks.Request.AdvanceHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.TestClocks.Request.Advance(frozenTime: frozenTime, expand: expand)
        )
    }
}
