public import Coder
public import IETF_RFC_3339
public import Stripe_Calls_1
import Stripe_Contracts_11
public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Signals {
    public struct AccountActivities: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Signals {
    public var accountActivities: Stripe.Path.V2.Signals.AccountActivities { .init(contract: contract) }
}

extension Stripe.Path.V2.Signals.AccountActivities {
    public func create(
        type: StripeContracts2.V2.Signals.AccountActivities.Request.Create.TypeValue,
        accountDetails: StripeContracts2.V2.Signals.AccountActivities.Request.Create.AccountDetails? = nil,
        accountEvaluation: String? = nil,
        loginAttempt: StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginAttempt? = nil,
        loginDecision: StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginDecision? = nil,
        occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        registrationAttempt: StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationAttempt? = nil,
        registrationDecision: StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationDecision? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2SignalsAccountActivity {
        try await self.contract.v2.signals.accountActivities.create(
            StripeContracts2.V2.Signals.AccountActivities.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.V2.Signals.AccountActivities.Request.Create(
                type: type,
                accountDetails: accountDetails,
                accountEvaluation: accountEvaluation,
                loginAttempt: loginAttempt,
                loginDecision: loginDecision,
                occurredAt: occurredAt,
                registrationAttempt: registrationAttempt,
                registrationDecision: registrationDecision
            )
        )
    }
}
