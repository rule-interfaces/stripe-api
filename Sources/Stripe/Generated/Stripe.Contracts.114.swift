public import Stripe_Calls_1
public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.ApplicationFee {
    public struct Refunds: Sendable {
        package let contract: StripeContracts.API
        package let fee: String
    }
}

extension Stripe.Path.ApplicationFee {
    public var refunds: Stripe.Path.ApplicationFee.Refunds { .init(contract: contract, fee: fee) }
}

extension Stripe.Path.ApplicationFee.Refunds {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.ApplicationFees.Refunds.Reply.List {
        try await self.contract.applicationFees.refunds.list(
            fee: self.fee,
            StripeContracts2.ApplicationFees.Refunds.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(amount: Int64? = nil, expand: [String]? = nil, metadata: [String: String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.FeeRefund {
        try await self.contract.applicationFees.refunds.create(
            fee: self.fee,
            StripeContracts2.ApplicationFees.Refunds.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.ApplicationFees.Refunds.Request.Create(amount: amount, expand: expand, metadata: metadata)
        )
    }
}
