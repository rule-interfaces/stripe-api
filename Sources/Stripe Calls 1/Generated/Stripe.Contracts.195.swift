public import Stripe_Contracts_8
public import Stripe_Types

extension Stripe.Path.Terminal {
    public struct Readers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Terminal {
    public var readers: Stripe.Path.Terminal.Readers { .init(contract: contract) }
}

extension Stripe.Path.Terminal.Readers {
    public func list(
        deploymentDetails: StripeContracts8.Terminal.Readers.Request.ListQuery.DeploymentDetails? = nil,
        deviceDeployGroup: String? = nil,
        deviceType: StripeContracts8.Terminal.Readers.Request.ListQuery.DeviceType? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        location: String? = nil,
        serialNumber: String? = nil,
        startingAfter: String? = nil,
        status: StripeContracts8.Terminal.Readers.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.List {
        try await self.contract.terminal.readers.list(
            StripeContracts8.Terminal.Readers.Request.ListQuery(
                deploymentDetails: deploymentDetails,
                deviceDeployGroup: deviceDeployGroup,
                deviceType: deviceType,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                location: location,
                serialNumber: serialNumber,
                startingAfter: startingAfter,
                status: status
            )
        )
    }

    public func create(
        registrationCode: String,
        expand: [String]? = nil,
        label: String? = nil,
        location: String? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TerminalReader {
        try await self.contract.terminal.readers.create(
            StripeContracts8.Terminal.Readers.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Readers.Request.Create(registrationCode: registrationCode, expand: expand, label: label, location: location, metadata: metadata)
        )
    }
}
