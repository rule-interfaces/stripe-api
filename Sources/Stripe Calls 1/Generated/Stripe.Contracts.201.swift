public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_6

extension Stripe.Path.Terminal {
    public struct DeviceDeployGroup: Sendable {
        package let contract: StripeContracts.API
        package let deviceDeployGroup: String
    }
}

extension Stripe.Path.Terminal {
    public func deviceDeployGroup(_ deviceDeployGroup: String) -> Stripe.Path.Terminal.DeviceDeployGroup { .init(contract: contract, deviceDeployGroup: deviceDeployGroup) }
}

extension Stripe.Path.Terminal.DeviceDeployGroup {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TerminalDeviceDeployGroup {
        try await self.contract.terminal.deviceDeployGroups.get(deviceDeployGroup: self.deviceDeployGroup, StripeContracts8.Terminal.DeviceDeployGroups.Request.GetQuery(expand: expand))
    }

    public func update(
        compatibleDeviceTypes: [StripeContracts8.Terminal.DeviceDeployGroups.Request.Update.CompatibleDeviceTypes]? = nil,
        expand: [String]? = nil,
        name: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceDeployGroup {
        try await self.contract.terminal.deviceDeployGroups.update(
            deviceDeployGroup: self.deviceDeployGroup,
            StripeContracts8.Terminal.DeviceDeployGroups.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.DeviceDeployGroups.Request.Update(compatibleDeviceTypes: compatibleDeviceTypes, expand: expand, name: name)
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedTerminalDeviceDeployGroup {
        try await self.contract.terminal.deviceDeployGroups.delete(deviceDeployGroup: self.deviceDeployGroup)
    }
}
