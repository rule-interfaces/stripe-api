import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.BillingPortal.Sessions {
    public static func holding() -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(
            answering: Interface::Interface.Replaced(held, Create.self) { input throws(Stripe.Failure) in
                let create = input.request
                return .init(
                    configuration: .id("bpc_test_1"),
                    created: 1_765_400_000,
                    customer: create.customer ?? "",
                    id: "bps_test_1",
                    livemode: false,
                    url: "https://billing.stripe.com/p/session/test_1",
                    returnUrl: create.returnUrl
                )
            }
        )
        return held
    }
}
