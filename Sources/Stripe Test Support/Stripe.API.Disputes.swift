import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.Disputes {
    public static func holding(_ disputes: [Stripe.Dispute] = []) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(
            answering: Interface::Interface.Replaced(held, List.self) { input throws(Stripe.Failure) in
                let query = input.query
                let page = disputes.page(after: query.startingAfter, limit: query.limit)
                return .init(data: page.data, hasMore: page.hasMore, url: "/v1/disputes")
            }
        )
        return held
    }
}
