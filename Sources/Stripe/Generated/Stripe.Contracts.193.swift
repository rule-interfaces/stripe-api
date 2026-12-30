public import Stripe_Calls_1
public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Schedule: Sendable {
        package let contract: StripeContracts.API
        package let schedule: String
    }
}

extension Stripe.Path {
    public func schedule(_ schedule: String) -> Stripe.Path.Schedule { .init(contract: contract, schedule: schedule) }
}

extension Stripe.Path.Schedule {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.SubscriptionSchedule {
        try await self.contract.subscriptionSchedules.get(schedule: self.schedule, StripeContracts7.SubscriptionSchedules.Request.GetQuery(expand: expand))
    }

    public func update(
        defaultSettings: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings? = nil,
        endBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.EndBehavior? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        pauseSchedules: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules]>? = nil,
        phases: [StripeContracts7.SubscriptionSchedules.Request.Update.Phases]? = nil,
        prorationBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.ProrationBehavior? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.SubscriptionSchedule {
        try await self.contract.subscriptionSchedules.update(
            schedule: self.schedule,
            StripeContracts7.SubscriptionSchedules.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.SubscriptionSchedules.Request.Update(
                defaultSettings: defaultSettings,
                endBehavior: endBehavior,
                expand: expand,
                metadata: metadata,
                pauseSchedules: pauseSchedules,
                phases: phases,
                prorationBehavior: prorationBehavior
            )
        )
    }

    public func cancel(expand: [String]? = nil, invoiceNow: Bool? = nil, prorate: Bool? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.SubscriptionSchedule {
        try await self.contract.subscriptionSchedules.cancel(
            schedule: self.schedule,
            StripeContracts7.SubscriptionSchedules.Request.CancelHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.SubscriptionSchedules.Request.Cancel(expand: expand, invoiceNow: invoiceNow, prorate: prorate)
        )
    }

    public func release(expand: [String]? = nil, preserveCancelDate: Bool? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.SubscriptionSchedule {
        try await self.contract.subscriptionSchedules.release(
            schedule: self.schedule,
            StripeContracts7.SubscriptionSchedules.Request.ReleaseHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.SubscriptionSchedules.Request.Release(expand: expand, preserveCancelDate: preserveCancelDate)
        )
    }
}
