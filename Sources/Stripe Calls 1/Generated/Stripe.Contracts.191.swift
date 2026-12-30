public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Terminal {
    public struct DeviceAssets: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Terminal {
    public var deviceAssets: Stripe.Path.Terminal.DeviceAssets { .init(contract: contract) }
}

extension Stripe.Path.Terminal.DeviceAssets {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        type: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.DeviceAssets.Reply.List {
        try await self.contract.terminal.deviceAssets.list(
            StripeContracts8.Terminal.DeviceAssets.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter, type: type)
        )
    }

    public func create(
        name: String,
        androidApk: StripeContracts8.Terminal.DeviceAssets.Request.Create.AndroidApk? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAsset {
        try await self.contract.terminal.deviceAssets.create(
            StripeContracts8.Terminal.DeviceAssets.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.DeviceAssets.Request.Create(name: name, androidApk: androidApk, expand: expand)
        )
    }
}
