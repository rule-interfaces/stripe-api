public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct SubscriptionSchedules: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var subscriptionSchedules: Stripe.Path.SubscriptionSchedules { .init(contract: contract) }
}

extension Stripe.Path.SubscriptionSchedules {
    public func list(
        canceledAt: StripeContracts7.SubscriptionSchedules.Request.ListQuery.CanceledAt? = nil,
        completedAt: StripeContracts7.SubscriptionSchedules.Request.ListQuery.CompletedAt? = nil,
        created: StripeContracts7.SubscriptionSchedules.Request.ListQuery.Created? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        releasedAt: StripeContracts7.SubscriptionSchedules.Request.ListQuery.ReleasedAt? = nil,
        scheduled: Bool? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts7.SubscriptionSchedules.Reply.List {
        try await self.contract.subscriptionSchedules.list(
            StripeContracts7.SubscriptionSchedules.Request.ListQuery(
                canceledAt: canceledAt,
                completedAt: completedAt,
                created: created,
                customer: customer,
                customerAccount: customerAccount,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                releasedAt: releasedAt,
                scheduled: scheduled,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        billingMode: StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        defaultSettings: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings? = nil,
        endBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.EndBehavior? = nil,
        expand: [String]? = nil,
        fromSubscription: String? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        pauseSchedules: [StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules]? = nil,
        phases: [StripeContracts7.SubscriptionSchedules.Request.Create.Phases]? = nil,
        startDate: StripeContracts7.SubscriptionSchedules.Request.Create.StartDate? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.SubscriptionSchedule {
        try await self.contract.subscriptionSchedules.create(
            StripeContracts7.SubscriptionSchedules.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.SubscriptionSchedules.Request.Create(
                billingMode: billingMode,
                customer: customer,
                customerAccount: customerAccount,
                defaultSettings: defaultSettings,
                endBehavior: endBehavior,
                expand: expand,
                fromSubscription: fromSubscription,
                metadata: metadata,
                pauseSchedules: pauseSchedules,
                phases: phases,
                startDate: startDate
            )
        )
    }
}
