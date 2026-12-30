public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path.Terminal {
    public struct Location: Sendable {
        package let contract: StripeContracts.API
        package let location: String
    }
}

extension Stripe.Path.Terminal {
    public func location(_ location: String) -> Stripe.Path.Terminal.Location { .init(contract: contract, location: location) }
}

extension Stripe.Path.Terminal.Location {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Locations.Reply.Get {
        try await self.contract.terminal.locations.get(location: self.location, StripeContracts8.Terminal.Locations.Request.GetQuery(expand: expand))
    }

    public func update(
        address: StripeContracts8.Terminal.Locations.Request.Update.Address? = nil,
        addressKana: StripeContracts8.Terminal.Locations.Request.Update.AddressKana? = nil,
        addressKanji: StripeContracts8.Terminal.Locations.Request.Update.AddressKanji? = nil,
        configurationOverrides: Stripe.Change<String>? = nil,
        deviceDeployGroups: Stripe.Change<[String]>? = nil,
        displayName: Stripe.Change<String>? = nil,
        displayNameKana: Stripe.Change<String>? = nil,
        displayNameKanji: Stripe.Change<String>? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        phone: Stripe.Change<String>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Locations.Reply.Update {
        try await self.contract.terminal.locations.update(
            location: self.location,
            StripeContracts8.Terminal.Locations.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Locations.Request.Update(
                address: address,
                addressKana: addressKana,
                addressKanji: addressKanji,
                configurationOverrides: configurationOverrides,
                deviceDeployGroups: deviceDeployGroups,
                displayName: displayName,
                displayNameKana: displayNameKana,
                displayNameKanji: displayNameKanji,
                expand: expand,
                metadata: metadata,
                phone: phone
            )
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedTerminalLocation { try await self.contract.terminal.locations.delete(location: self.location) }
}
