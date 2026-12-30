public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Billing {
    public struct CreditGrants: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Billing {
    public var creditGrants: Stripe.Path.Billing.CreditGrants { .init(contract: contract) }
}

extension Stripe.Path.Billing.CreditGrants {
    public func list(
        customer: String? = nil,
        customerAccount: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.Billing.CreditGrants.Reply.List {
        try await self.contract.billing.creditGrants.list(
            StripeContracts2.Billing.CreditGrants.Request.ListQuery(
                customer: customer,
                customerAccount: customerAccount,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        amount: StripeContracts2.Billing.CreditGrants.Request.Create.Amount,
        applicabilityConfig: StripeContracts2.Billing.CreditGrants.Request.Create.ApplicabilityConfig,
        category: StripeContracts2.Billing.CreditGrants.Request.Create.Category? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        effectiveAt: Int64? = nil,
        expand: [String]? = nil,
        expiresAt: Int64? = nil,
        metadata: [String: String]? = nil,
        name: String? = nil,
        priority: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.BillingCreditGrant {
        try await self.contract.billing.creditGrants.create(
            StripeContracts2.Billing.CreditGrants.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.CreditGrants.Request.Create(
                amount: amount,
                applicabilityConfig: applicabilityConfig,
                category: category,
                customer: customer,
                customerAccount: customerAccount,
                effectiveAt: effectiveAt,
                expand: expand,
                expiresAt: expiresAt,
                metadata: metadata,
                name: name,
                priority: priority
            )
        )
    }
}
