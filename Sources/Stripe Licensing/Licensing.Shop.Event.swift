#if Licensing && Shop
    import JSON
    import Licensing
    import Licensing_Shop
    import Stripe

    extension Licensing.Shop.Event {
        init(_ delivery: Licensing.Checkout.Delivery, secret: Swift.String, tolerance: Swift.Duration) throws(Licensing.Checkout.Failure) {
            let event = try Licensing.Checkout.event(delivery, secret: secret, tolerance: tolerance)
            switch event.kind {
            case .completed, .succeeded:
                let session: Stripe.CheckoutSession
                do throws(JSON.Error) {
                    session = try event.object()
                } catch {
                    throw .malformed
                }
                guard session.livemode == event.livemode else { throw .malformed }
                self = .bought(Licensing.Shop.Purchase(session))

            case .refunded, .disputed:
                self = .returned(Licensing.Mode(Stripe.Mode(livemode: event.livemode)))

            case .paid, .deleted, .declined, .settled, .charged, .refused, .added, .altered, .removed, nil:
                self = .other(Licensing.Mode(Stripe.Mode(livemode: event.livemode)))
            }
        }
    }
#endif
