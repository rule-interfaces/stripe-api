public import Stripe_Calls_1
import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_6

extension Stripe.Path {
    public struct Plan: Sendable {
        package let contract: StripeContracts.API
        package let plan: String
    }
}

extension Stripe.Path {
    public func plan(_ plan: String) -> Stripe.Path.Plan { .init(contract: contract, plan: plan) }
}

extension Stripe.Path.Plan {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Plan {
        try await self.contract.plans.get(plan: self.plan, StripeContracts6.Plans.Request.GetQuery(expand: expand))
    }

    public func update(
        active: Bool? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        nickname: String? = nil,
        product: String? = nil,
        trialPeriodDays: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Plan {
        try await self.contract.plans.update(
            plan: self.plan,
            StripeContracts6.Plans.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Plans.Request.Update(active: active, expand: expand, metadata: metadata, nickname: nickname, product: product, trialPeriodDays: trialPeriodDays)
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedPlan { try await self.contract.plans.delete(plan: self.plan) }
}
