import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.BalanceTransactions {
    public static func holding(_ transactions: [Stripe.BalanceTransaction] = []) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(
            answering: Interface::Interface.Replaced(held, List.self) { input throws(Stripe.Failure) in
                let query = input.query
                let page = transactions.page(after: query.startingAfter, limit: query.limit)
                return .init(data: page.data, hasMore: page.hasMore, url: "/v1/balance_transactions")
            }
        )
        return held
    }
}
