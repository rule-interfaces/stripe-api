import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.AccountLinks {
    public static func holding() -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(
            answering: Interface::Interface.Replaced(held, Create.self) { input throws(Stripe.Failure) in
                .init(created: 1_765_400_000, expiresAt: 1_765_400_300, url: "https://connect.stripe.com/setup/e/" + input.request.account)
            }
        )
        return held
    }
}
