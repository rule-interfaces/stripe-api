import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.Checkout.Sessions {
    public static func holding(_ sessions: [Stripe.CheckoutSession] = []) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(
            answering: Interface::Interface.Replaced(held, List.self) { input throws(Stripe.Failure) in
                let query = input.query
                let found = sessions.filter { session in
                    (query.status == nil || session.status?.description == query.status?.description)
                        && (query.paymentIntent == nil || session.paymentIntent?.id == query.paymentIntent)
                        && (query.customerDetails == nil || session.customerDetails?.email == query.customerDetails?.email)
                }
                let page = found.page(after: query.startingAfter, limit: query.limit)
                return .init(data: page.data, hasMore: page.hasMore, url: "/v1/checkout/sessions")
            }
        )
        held = Self(
            answering: Interface::Interface.Replaced(held, Create.self) { input throws(Stripe.Failure) in
                let create = input.request
                guard create.lineItems?.isEmpty == false || create.mode == .setup else { throw .refused(.invalid("line_items"), .badRequest) }
                var session = Stripe.CheckoutSession.invented(0)
                session.id = "cs_test_" + (input.headers.idempotencyKey ?? "\(sessions.count + 1)")
                session.created = 1_765_400_000
                session.mode = create.mode.flatMap { .init(rawValue: $0.description) } ?? .payment
                session.status = .open
                session.paymentStatus = .unpaid
                session.url = "https://checkout.stripe.com/c/pay/" + session.id
                session.metadata = create.metadata
                return session
            }
        )
        held = Self(answering: Interface::Interface.Replaced(held, Get.self) { input throws(Stripe.Failure) in try sessions.held(input.session, "checkout.session") })
        held = Self(
            answering: Interface::Interface.Replaced(held, Update.self) { input throws(Stripe.Failure) in
                var session = try sessions.held(input.session, "checkout.session")
                if case .set(let metadata)? = input.request.metadata { session.metadata = (session.metadata ?? [:]).merging(metadata) { $1 } }
                return session
            }
        )
        return held
    }
}
