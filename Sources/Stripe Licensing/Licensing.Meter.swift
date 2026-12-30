#if Licensing
    public import HTTP
    public import HTTP_Client
    import JSON
    public import Licensing
    public import Stripe
    import Time

    extension Licensing.Meter {
        public static func stripe(
            _ stripe: Stripe.API,
            secret: Swift.String,
            billingAddress: Stripe.API.Checkout.Sessions.Request.Create.BillingAddressCollection,
            managedPayments: Stripe.API.Checkout.Sessions.Request.Create.ManagedPayments
        ) -> Self {
            Self(
                open: { input throws(Licensing.Checkout.Failure) in
                    guard let create = Stripe.API.Checkout.Sessions.Request.Create(input.offer, billingAddress: billingAddress, managedPayments: managedPayments) else { throw .unavailable(0) }
                    let session: Stripe.CheckoutSession
                    do throws(Stripe.Failure) {
                        session = try await stripe.checkout.sessions.create(.init(), create)
                    } catch {
                        throw Licensing.Checkout.Failure(error)
                    }
                    return try Licensing.Checkout.page(session.url)
                },
                report: { input throws(Licensing.Checkout.Failure) in
                    let reading = input.reading
                    do throws(Stripe.Failure) {
                        _ = try await Stripe.Path(stripe).billing.meterEvents.create(
                            eventName: reading.event,
                            payload: [Self.customer: reading.customer, Self.value: "\(Swift.Int(clamping: reading.units))"],
                            identifier: reading.identifier,
                            timestamp: reading.moment.seconds,
                            idempotencyKey: reading.identifier
                        )
                    } catch {
                        throw Licensing.Checkout.Failure(error)
                    }
                },
                manage: { input throws(Licensing.Checkout.Failure) in
                    try await Licensing.Checkout.portal(stripe, customer: input.customer, back: input.back)
                },
                read: { input throws(Licensing.Checkout.Failure) in
                    try Event(input.delivery, secret: secret, tolerance: Self.tolerance)
                }
            )
        }

        public static func stripe(
            key: Swift.String,
            secret: Swift.String,
            over client: HTTP.Client,
            billingAddress: Stripe.API.Checkout.Sessions.Request.Create.BillingAddressCollection,
            managedPayments: Stripe.API.Checkout.Sessions.Request.Create.ManagedPayments
        ) -> Self {
            guard let stripe = Licensing.Checkout.api(key: key, over: client) else {
                return Self(
                    open: { _ throws(Licensing.Checkout.Failure) in throw .unavailable(0) },
                    report: { _ throws(Licensing.Checkout.Failure) in throw .unavailable(0) },
                    manage: { _ throws(Licensing.Checkout.Failure) in throw .unavailable(0) },
                    read: { input throws(Licensing.Checkout.Failure) in try Event(input.delivery, secret: secret, tolerance: Self.tolerance) }
                )
            }
            return Self.stripe(stripe, secret: secret, billingAddress: billingAddress, managedPayments: managedPayments)
        }

        static let tolerance = Swift.Duration.seconds(300)

        static let sale = "licensing-meter"

        static let customer = "stripe_customer_id"

        static let value = "value"
    }
#endif
