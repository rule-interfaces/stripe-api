import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.Transfers {
    public static func holding(_ accounts: [Stripe.Account] = []) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(
            answering: Interface::Interface.Replaced(held, Create.self) { input throws(Stripe.Failure) in
                let create = input.request
                guard accounts.contains(where: { $0.id == create.destination && $0.payoutsEnabled == true }) else {
                    throw .refused(.invalid("destination", "No such destination: '\(create.destination)'"), .badRequest)
                }
                guard let amount = create.amount, amount > 0 else { throw .refused(.invalid("amount"), .badRequest) }
                var transfer: Stripe.Transfer = Stripe.Example.made(as: .transfer)
                transfer.id = "tr_test_" + (input.headers.idempotencyKey ?? "1")
                transfer.amount = amount
                transfer.currency = create.currency
                transfer.destination = .id(create.destination)
                transfer.transferGroup = create.transferGroup
                transfer.created = 1_765_400_000
                transfer.metadata = create.metadata ?? [:]
                return transfer
            }
        )
        return held
    }
}
