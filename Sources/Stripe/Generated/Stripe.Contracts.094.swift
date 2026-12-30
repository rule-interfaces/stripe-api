public import Stripe_Calls_1
import Stripe_Contracts_11
public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Signals {
    public struct AccountEvaluations: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Signals {
    public var accountEvaluations: Stripe.Path.V2.Signals.AccountEvaluations { .init(contract: contract) }
}

extension Stripe.Path.V2.Signals.AccountEvaluations {
    public func create(
        accountDetails: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails,
        requestedSignals: [StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.RequestedSignals],
        accountActivityDetails: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2SignalsAccountEvaluation {
        try await self.contract.v2.signals.accountEvaluations.create(
            StripeContracts2.V2.Signals.AccountEvaluations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.V2.Signals.AccountEvaluations.Request.Create(accountDetails: accountDetails, requestedSignals: requestedSignals, accountActivityDetails: accountActivityDetails)
        )
    }
}
