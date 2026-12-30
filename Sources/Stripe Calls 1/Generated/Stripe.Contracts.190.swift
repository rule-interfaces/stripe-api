public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Terminal {
    public struct DeviceAssetVersions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Terminal {
    public var deviceAssetVersions: Stripe.Path.Terminal.DeviceAssetVersions { .init(contract: contract) }
}

extension Stripe.Path.Terminal.DeviceAssetVersions {
    public func list(
        deviceAsset: String,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.DeviceAssetVersions.Reply.List {
        try await self.contract.terminal.deviceAssetVersions.list(
            StripeContracts8.Terminal.DeviceAssetVersions.Request.ListQuery(deviceAsset: deviceAsset, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        compatibleDeviceTypes: [StripeContracts8.Terminal.DeviceAssetVersions.Request.Create.CompatibleDeviceTypes],
        deviceAsset: String,
        file: String,
        appReview: StripeContracts8.Terminal.DeviceAssetVersions.Request.Create.AppReview? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAssetVersion {
        try await self.contract.terminal.deviceAssetVersions.create(
            StripeContracts8.Terminal.DeviceAssetVersions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.DeviceAssetVersions.Request.Create(compatibleDeviceTypes: compatibleDeviceTypes, deviceAsset: deviceAsset, file: file, appReview: appReview, expand: expand)
        )
    }
}
