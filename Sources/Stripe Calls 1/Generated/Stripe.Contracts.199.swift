public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Terminal {
    public struct DeviceAssetVersion: Sendable {
        package let contract: StripeContracts.API
        package let deviceAssetVersion: String
    }
}

extension Stripe.Path.Terminal {
    public func deviceAssetVersion(_ deviceAssetVersion: String) -> Stripe.Path.Terminal.DeviceAssetVersion { .init(contract: contract, deviceAssetVersion: deviceAssetVersion) }
}

extension Stripe.Path.Terminal.DeviceAssetVersion {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAssetVersion {
        try await self.contract.terminal.deviceAssetVersions.get(deviceAssetVersion: self.deviceAssetVersion, StripeContracts8.Terminal.DeviceAssetVersions.Request.GetQuery(expand: expand))
    }

    public func update(
        appReview: StripeContracts8.Terminal.DeviceAssetVersions.Request.Update.AppReview? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAssetVersion {
        try await self.contract.terminal.deviceAssetVersions.update(
            deviceAssetVersion: self.deviceAssetVersion,
            StripeContracts8.Terminal.DeviceAssetVersions.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.DeviceAssetVersions.Request.Update(appReview: appReview, expand: expand)
        )
    }

    public func archive(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAssetVersion {
        try await self.contract.terminal.deviceAssetVersions.archive(
            deviceAssetVersion: self.deviceAssetVersion,
            StripeContracts8.Terminal.DeviceAssetVersions.Request.ArchiveHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.DeviceAssetVersions.Request.Archive(expand: expand)
        )
    }

    public func unarchive(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAssetVersion {
        try await self.contract.terminal.deviceAssetVersions.unarchive(
            deviceAssetVersion: self.deviceAssetVersion,
            StripeContracts8.Terminal.DeviceAssetVersions.Request.UnarchiveHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.DeviceAssetVersions.Request.Unarchive(expand: expand)
        )
    }
}
