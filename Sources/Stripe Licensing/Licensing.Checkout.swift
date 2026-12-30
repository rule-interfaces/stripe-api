#if Licensing
    public import HTTP
    public import HTTP_Client
    import HTTP_Client_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    public import Licensing
    public import Stripe
    import Stripe_HTTP_Client
    import Time

    extension Licensing.Checkout {
        public static func stripe(
            key: Swift.String,
            secret: Swift.String,
            over client: HTTP.Client,
            taxCode: Swift.String,
            company: Stripe.API.Checkout.Sessions.Request.Create.CustomFields,
            billingAddress: Stripe.API.Checkout.Sessions.Request.Create.BillingAddressCollection,
            managedPayments: Stripe.API.Checkout.Sessions.Request.Create.ManagedPayments,
            tolerance: Swift.Duration = .seconds(300)
        ) -> Self {
            let stripe = Self.api(key: key, over: client)
            return Self(
                open: { input throws(Failure) in
                    guard let stripe,
                        let create = Stripe.API.Checkout.Sessions.Request.Create(
                            input.purchase,
                            taxCode: taxCode,
                            company: company,
                            billingAddress: billingAddress,
                            managedPayments: managedPayments
                        )
                    else { throw .unavailable(0) }
                    let session: Stripe.CheckoutSession
                    do throws(Stripe.Failure) {
                        session = try await stripe.checkout.sessions.create(.init(), create)
                    } catch {
                        throw Failure(error)
                    }
                    return try Self.page(session.url)
                },
                manage: { input throws(Failure) in
                    guard let stripe else { throw .unavailable(0) }
                    return try await Self.portal(stripe, customer: input.customer, back: input.back)
                },
                read: { input throws(Failure) in
                    try Event(input.delivery, secret: secret, tolerance: tolerance, company: company.key)
                },
                settlement: { input throws(Failure) in
                    guard let stripe else { throw .unavailable(0) }
                    return try await Settled(input.reference, asking: stripe)
                }
            )
        }

        static let sale = "licensing-grant"
    }

    extension Licensing.Checkout {
        static func api(key: Swift.String, over client: HTTP.Client) -> Stripe.API? {
            do throws(IETF.RFC.`9110`.Field.Error) {
                return Stripe.API(over: try Stripe.client(key: key, over: client))
            } catch {
                return nil
            }
        }

        static func address(_ text: Swift.String) -> IETF.RFC.`3986`.URI? {
            do throws(IETF.RFC.`3986`.Error) {
                return try IETF.RFC.`3986`.URI(text)
            } catch {
                return nil
            }
        }

        static func portal(_ stripe: Stripe.API, customer: Swift.String, back: Swift.String) async throws(Failure) -> Swift.String {
            guard let back = Self.address(back) else { throw .unavailable(0) }
            let portal: Stripe.BillingPortalSession
            do throws(Stripe.Failure) {
                portal = try await Stripe.Path(stripe).billingPortal.sessions.create(customer: customer, returnUrl: back.value)
            } catch {
                throw Failure(error)
            }
            return try Self.page(portal.url)
        }

        static func event(_ delivery: Delivery, secret: Swift.String, tolerance: Swift.Duration) throws(Failure) -> Stripe.Event {
            do throws(Stripe.Webhook.Failure) {
                try Stripe.Webhook.Signature(header: delivery.signature)
                    .verify(delivery.body, secret: secret, at: delivery.moment.seconds, tolerance: tolerance.components.seconds)
            } catch {
                throw .forged
            }
            do throws(Stripe.Webhook.Failure) {
                return try Stripe.Event(delivery.body)
            } catch {
                throw .malformed
            }
        }

        static func page(_ text: Swift.String?) throws(Failure) -> Swift.String {
            guard let address = text.flatMap(Self.address), address.scheme?.value == "https" else { throw .malformed }
            return address.description
        }
    }
#endif
