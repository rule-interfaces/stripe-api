public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Terminal {
    public struct Locations: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Terminal {
    public var locations: Stripe.Path.Terminal.Locations { .init(contract: contract) }
}

extension Stripe.Path.Terminal.Locations {
    public func list(
        deviceDeployGroup: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Locations.Reply.List {
        try await self.contract.terminal.locations.list(
            StripeContracts8.Terminal.Locations.Request.ListQuery(deviceDeployGroup: deviceDeployGroup, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        address: StripeContracts8.Terminal.Locations.Request.Create.Address? = nil,
        addressKana: StripeContracts8.Terminal.Locations.Request.Create.AddressKana? = nil,
        addressKanji: StripeContracts8.Terminal.Locations.Request.Create.AddressKanji? = nil,
        configurationOverrides: String? = nil,
        displayName: String? = nil,
        displayNameKana: String? = nil,
        displayNameKanji: String? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        phone: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TerminalLocation {
        try await self.contract.terminal.locations.create(
            StripeContracts8.Terminal.Locations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Locations.Request.Create(
                address: address,
                addressKana: addressKana,
                addressKanji: addressKanji,
                configurationOverrides: configurationOverrides,
                displayName: displayName,
                displayNameKana: displayNameKana,
                displayNameKanji: displayNameKanji,
                expand: expand,
                metadata: metadata,
                phone: phone
            )
        )
    }
}
