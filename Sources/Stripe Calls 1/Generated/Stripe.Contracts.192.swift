public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Terminal {
    public struct DeviceDeployGroups: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Terminal {
    public var deviceDeployGroups: Stripe.Path.Terminal.DeviceDeployGroups { .init(contract: contract) }
}

extension Stripe.Path.Terminal.DeviceDeployGroups {
    public func list(
        deviceType: StripeContracts8.Terminal.DeviceDeployGroups.Request.ListQuery.DeviceType? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        isDefault: Bool? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.DeviceDeployGroups.Reply.List {
        try await self.contract.terminal.deviceDeployGroups.list(
            StripeContracts8.Terminal.DeviceDeployGroups.Request.ListQuery(
                deviceType: deviceType,
                endingBefore: endingBefore,
                expand: expand,
                isDefault: isDefault,
                limit: limit,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        compatibleDeviceTypes: [StripeContracts8.Terminal.DeviceDeployGroups.Request.Create.CompatibleDeviceTypes],
        name: String,
        expand: [String]? = nil,
        isDefault: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceDeployGroup {
        try await self.contract.terminal.deviceDeployGroups.create(
            StripeContracts8.Terminal.DeviceDeployGroups.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.DeviceDeployGroups.Request.Create(compatibleDeviceTypes: compatibleDeviceTypes, name: name, expand: expand, isDefault: isDefault)
        )
    }
}
