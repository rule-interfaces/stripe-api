import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.Payouts {
    public static func holding(_ payouts: [Stripe.Payout] = []) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(
            answering: Interface::Interface.Replaced(held, List.self) { input throws(Stripe.Failure) in
                let query = input.query
                let found = payouts.filter { payout in
                    let isArrived =
                        switch query.arrivalDate {
                        case .rangeQuerySpecs(let range)?:
                            (range.gte.map { $0 <= payout.arrivalDate } ?? true) && (range.lt.map { payout.arrivalDate < $0 } ?? true)

                        default: true
                        }
                    return isArrived && (query.status == nil || query.status == payout.status)
                }
                let page = found.page(after: query.startingAfter, limit: query.limit)
                return .init(data: page.data, hasMore: page.hasMore, url: "/v1/payouts")
            }
        )
        return held
    }
}
