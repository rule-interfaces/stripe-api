public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path.Terminal {
    public struct Configuration: Sendable {
        package let contract: StripeContracts.API
        package let configuration: String
    }
}

extension Stripe.Path.Terminal {
    public func configuration(_ configuration: String) -> Stripe.Path.Terminal.Configuration { .init(contract: contract, configuration: configuration) }
}

extension Stripe.Path.Terminal.Configuration {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Configurations.Reply.Get {
        try await self.contract.terminal.configurations.get(configuration: self.configuration, StripeContracts8.Terminal.Configurations.Request.GetQuery(expand: expand))
    }

    public func update(
        bbposWisepad3: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.BbposWisepad3>? = nil,
        bbposWiseposE: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.BbposWiseposE>? = nil,
        cellular: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.Cellular>? = nil,
        expand: [String]? = nil,
        name: String? = nil,
        offline: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.Offline>? = nil,
        readerSecurity: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.ReaderSecurity>? = nil,
        rebootWindow: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.RebootWindow>? = nil,
        stripeS700: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.StripeS700>? = nil,
        stripeS710: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.StripeS710>? = nil,
        stripeT600: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.StripeT600>? = nil,
        tipping: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.Tipping>? = nil,
        verifoneM425: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneM425>? = nil,
        verifoneP400: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneP400>? = nil,
        verifoneP630: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneP630>? = nil,
        verifoneUx700: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneUx700>? = nil,
        verifoneV660p: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.VerifoneV660p>? = nil,
        wifi: Stripe.Change<StripeContracts8.Terminal.Configurations.Request.Update.Wifi>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Configurations.Reply.Update {
        try await self.contract.terminal.configurations.update(
            configuration: self.configuration,
            StripeContracts8.Terminal.Configurations.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Configurations.Request.Update(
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

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedTerminalConfiguration { try await self.contract.terminal.configurations.delete(configuration: self.configuration) }
}
