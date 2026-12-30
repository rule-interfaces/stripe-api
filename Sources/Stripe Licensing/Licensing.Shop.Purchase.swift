#if Licensing && Shop
    import Licensing
    import Licensing_Shop
    import Stripe
    import Time

    extension Licensing.Shop.Purchase {
        init(_ session: Stripe.CheckoutSession) {
            let payment: Payment =
                switch (session.status, session.paymentStatus) {
                case (.complete, .paid), (.complete, .noPaymentRequired): .paid
                case (.open, _), (.complete, .unpaid): .waiting
                default: .lapsed
                }
            let charge = session.paymentIntent?.object?.latestCharge?.object
            self.init(
                id: session.id,
                mode: Licensing.Mode(Stripe.Mode(livemode: session.livemode)),
                created: Time.Instant(secondsSinceUnixEpoch: session.created),
                payment: payment,
                offer: session.paymentLink?.id,
                email: session.customerDetails?.email.map { Licensing.Email($0) },
                refunded: charge.map { $0.refunded || $0.disputed } ?? (session.paymentStatus == .noPaymentRequired ? false : nil)
            )
        }
    }
#endif
