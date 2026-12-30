public import Coder
public import ISO_4217
public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path.TestHelpers.Issuing {
    public struct Settlements: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers.Issuing {
    public var settlements: Stripe.Path.TestHelpers.Issuing.Settlements { .init(contract: contract) }
}

extension Stripe.Path.TestHelpers.Issuing.Settlements {
    public func create(
        bin: String,
        clearingDate: Int64,
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        netTotalAmount: Int64,
        expand: [String]? = nil,
        interchangeFeesAmount: Int64? = nil,
        network: StripeContracts9.TestHelpers.Issuing.Settlements.Request.Create.Network? = nil,
        networkSettlementIdentifier: String? = nil,
        transactionAmount: Int64? = nil,
        transactionCount: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingSettlement {
        try await self.contract.testHelpers.issuing.settlements.create(
            StripeContracts9.TestHelpers.Issuing.Settlements.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.Settlements.Request.Create(
                bin: bin,
                clearingDate: clearingDate,
                currency: currency,
                netTotalAmount: netTotalAmount,
                expand: expand,
                interchangeFeesAmount: interchangeFeesAmount,
                network: network,
                networkSettlementIdentifier: networkSettlementIdentifier,
                transactionAmount: transactionAmount,
                transactionCount: transactionCount
            )
        )
    }
}
