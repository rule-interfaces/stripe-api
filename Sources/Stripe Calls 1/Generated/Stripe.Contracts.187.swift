public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Terminal {
    public struct Configurations: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Terminal {
    public var configurations: Stripe.Path.Terminal.Configurations { .init(contract: contract) }
}

extension Stripe.Path.Terminal.Configurations {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        isAccountDefault: Bool? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Configurations.Reply.List {
        try await self.contract.terminal.configurations.list(
            StripeContracts8.Terminal.Configurations.Request.ListQuery(endingBefore: endingBefore, expand: expand, isAccountDefault: isAccountDefault, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        bbposWisepad3: StripeContracts8.Terminal.Configurations.Request.Create.BbposWisepad3? = nil,
        bbposWiseposE: StripeContracts8.Terminal.Configurations.Request.Create.BbposWiseposE? = nil,
        cellular: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.Cellular>? = nil,
        expand: [String]? = nil,
        name: String? = nil,
        offline: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.Offline>? = nil,
        readerSecurity: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.ReaderSecurity>? = nil,
        rebootWindow: StripeContracts8.Terminal.Configurations.Request.Create.RebootWindow? = nil,
        stripeS700: StripeContracts8.Terminal.Configurations.Request.Create.StripeS700? = nil,
        stripeS710: StripeContracts8.Terminal.Configurations.Request.Create.StripeS710? = nil,
        stripeT600: StripeContracts8.Terminal.Configurations.Request.Create.StripeT600? = nil,
        tipping: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.Tipping>? = nil,
        verifoneM425: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneM425? = nil,
        verifoneP400: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneP400? = nil,
        verifoneP630: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneP630? = nil,
        verifoneUx700: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneUx700? = nil,
        verifoneV660p: StripeContracts8.Terminal.Configurations.Request.Create.VerifoneV660p? = nil,
        wifi: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Create.Wifi>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TerminalConfiguration {
        try await self.contract.terminal.configurations.create(
            StripeContracts8.Terminal.Configurations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Configurations.Request.Create(
                bbposWisepad3: bbposWisepad3,
                bbposWiseposE: bbposWiseposE,
                cellular: cellular,
                expand: expand,
                name: name,
                offline: offline,
                readerSecurity: readerSecurity,
                rebootWindow: rebootWindow,
                stripeS700: stripeS700,
                stripeS710: stripeS710,
                stripeT600: stripeT600,
                tipping: tipping,
                verifoneM425: verifoneM425,
                verifoneP400: verifoneP400,
                verifoneP630: verifoneP630,
                verifoneUx700: verifoneUx700,
                verifoneV660p: verifoneV660p,
                wifi: wifi
            )
        )
    }
}
