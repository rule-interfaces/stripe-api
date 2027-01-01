import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.Accounts {
    public static func holding(_ accounts: [Stripe.Account] = []) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(
            answering: Interface::Interface.Replaced(held, Create.self) { input throws(Stripe.Failure) in
                let create = input.request
                var account = Stripe.Account.invented("acct_test_" + (input.headers.idempotencyKey ?? "\(accounts.count + 1)")) { $0.payoutsEnabled = false }
                account.email = create.email
                account.country = create.country
                account.detailsSubmitted = false
                if case .set(let metadata)? = create.metadata { account.metadata = metadata }
                return account
            }
        )
        held = Self(answering: Interface::Interface.Replaced(held, Get.self) { input throws(Stripe.Failure) in try accounts.held(input.account, "account") })
        return held
    }
}
