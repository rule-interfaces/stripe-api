import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Terminal {
    public struct DeviceAsset: Sendable {
        package let contract: StripeContracts.API
        package let deviceAsset: String
    }
}

extension Stripe.Path.Terminal {
    public func deviceAsset(_ deviceAsset: String) -> Stripe.Path.Terminal.DeviceAsset { .init(contract: contract, deviceAsset: deviceAsset) }
}

extension Stripe.Path.Terminal.DeviceAsset {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAsset {
        try await self.contract.terminal.deviceAssets.get(deviceAsset: self.deviceAsset, StripeContracts8.Terminal.DeviceAssets.Request.GetQuery(expand: expand))
    }

    public func archive(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAsset {
        try await self.contract.terminal.deviceAssets.archive(
            deviceAsset: self.deviceAsset,
            StripeContracts8.Terminal.DeviceAssets.Request.ArchiveHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.DeviceAssets.Request.Archive(expand: expand)
        )
    }

    public func unarchive(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAsset {
        try await self.contract.terminal.deviceAssets.unarchive(
            deviceAsset: self.deviceAsset,
            StripeContracts8.Terminal.DeviceAssets.Request.UnarchiveHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.DeviceAssets.Request.Unarchive(expand: expand)
        )
    }
}
