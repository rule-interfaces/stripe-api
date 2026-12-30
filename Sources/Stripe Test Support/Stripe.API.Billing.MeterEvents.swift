import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.Billing.MeterEvents {
    public static func holding() -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(
            answering: Interface::Interface.Replaced(held, Create.self) { input throws(Stripe.Failure) in
                let create = input.request
                return .init(
                    created: 1_765_400_000,
                    eventName: create.eventName,
                    identifier: create.identifier ?? "identifier_test_1",
                    livemode: false,
                    payload: create.payload,
                    timestamp: create.timestamp ?? 1_765_400_000
                )
            }
        )
        return held
    }
}
