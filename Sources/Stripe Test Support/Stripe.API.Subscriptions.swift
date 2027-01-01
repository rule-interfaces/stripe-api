import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.Subscriptions {
    public static func holding(_ subscriptions: [Stripe.Subscription] = [], prices: [Stripe.Price] = []) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        let priced = Dictionary(prices.map { ($0.id, $0) }) { first, _ in first }
        held = Self(answering: Interface::Interface.Replaced(held, Get.self) { input throws(Stripe.Failure) in try subscriptions.held(input.subscription, "subscription") })
        held = Self(
            answering: Interface::Interface.Replaced(held, Delete.self) { input throws(Stripe.Failure) in
                var subscription = try subscriptions.held(input.subscription, "subscription")
                subscription.status = .canceled
                return subscription
            }
        )
        held = Self(
            answering: Interface::Interface.Replaced(held, Create.self) { input throws(Stripe.Failure) in
                let create = input.request
                var items: [Stripe.SubscriptionItem] = []
                for (index, item) in (create.items ?? []).enumerated() {
                    let id = item.price ?? ""
                    guard let price = priced[id] else { throw .refused(.missing(id, kind: "price"), .badRequest) }
                    items.append(.invented("si_test_\(index + 1)", price: price, quantity: item.quantity ?? 1))
                }
                guard !items.isEmpty else { throw .refused(.invalid("items"), .badRequest) }
                let key = input.headers.idempotencyKey ?? "1"
                var invoice = Stripe.Invoice.invented("in_test_" + key, status: .open)
                invoice.currency = items[0].price.currency
                if create.expand?.contains("latest_invoice.confirmation_secret") == true {
                    invoice.confirmationSecret = .init(clientSecret: "pi_test_secret_test", type: "payment_intent")
                }
                var subscription = Stripe.Subscription.invented(
                    "sub_test_" + key,
                    status: create.paymentBehavior == .defaultIncomplete ? .incomplete : .active,
                    customer: create.customer ?? "cus_test_1",
                    items: items
                )
                subscription.created = 1_765_400_000
                subscription.cancelAtPeriodEnd = false
                if case .set(let metadata)? = create.metadata { subscription.metadata = metadata }
                if case .set(let discounts)? = create.discounts { subscription.discounts = discounts.compactMap(\.discount).map { .id($0) } }
                subscription.latestInvoice = (create.expand ?? []).isEmpty ? .id(invoice.id) : .object(.init(invoice))
                return subscription
            }
        )
        held = Self(
            answering: Interface::Interface.Replaced(held, Update.self) { input throws(Stripe.Failure) in
                var subscription = try subscriptions.held(input.subscription, "subscription")
                let update = input.request
                var places = Dictionary(grouping: subscription.items.data.indices) { subscription.items.data[$0].id }
                var deleted: Set<Int> = []
                for change in update.items ?? [] {
                    if let id = change.id {
                        guard let index = places[id]?.first else {
                            throw .refused(.missing(id, kind: "subscription item"), .badRequest)
                        }
                        if change.deleted == true {
                            places[id]?.removeFirst()
                            deleted.insert(index)
                            continue
                        }
                        if let quantity = change.quantity { subscription.items.data[index].quantity = quantity }
                        if let price = change.price { subscription.items.data[index].price = priced[price] ?? .invented(price) }
                    } else if let price = change.price {
                        guard let found = priced[price] else { throw .refused(.missing(price, kind: "price"), .badRequest) }
                        let number = subscription.items.data.count - deleted.count + 1
                        let added = Stripe.SubscriptionItem.invented("si_test_\(number)", price: found, quantity: change.quantity ?? 1)
                        places[added.id, default: []].append(subscription.items.data.count)
                        subscription.items.data.append(added)
                    }
                }
                subscription.items.data = subscription.items.data.enumerated().filter { !deleted.contains($0.offset) }.map(\.element)
                if let isEnding = update.cancelAtPeriodEnd { subscription.cancelAtPeriodEnd = isEnding }
                if case .set(let metadata)? = update.metadata { subscription.metadata = metadata }
                if case .set(let discounts)? = update.discounts { subscription.discounts = discounts.compactMap(\.discount).map { .id($0) } }
                return subscription
            }
        )
        return held
    }
}
