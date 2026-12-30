import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.Prices {
    public static func holding(_ prices: [Stripe.Price] = []) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(
            answering: Interface::Interface.Replaced(held, List.self) { input throws(Stripe.Failure) in
                let query = input.query
                let found = prices.filter { price in
                    (query.product == nil || price.product.id == query.product)
                        && (query.lookupKeys == nil || price.lookupKey.map { query.lookupKeys?.contains($0) == true } == true)
                        && (query.active == nil || price.active == query.active)
                }
                let page = found.page(after: query.startingAfter, limit: query.limit)
                return .init(data: page.data, hasMore: page.hasMore, url: "/v1/prices")
            }
        )
        return held
    }
}
