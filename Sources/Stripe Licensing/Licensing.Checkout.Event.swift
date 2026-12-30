#if Licensing
    import Cardinal
    import Email
    import JSON
    import Licensing
    import Stripe

    extension Licensing.Checkout.Event {
        init(_ delivery: Licensing.Checkout.Delivery, secret: Swift.String, tolerance: Swift.Duration, company: Swift.String) throws(Licensing.Checkout.Failure) {
            let event = try Licensing.Checkout.event(delivery, secret: secret, tolerance: tolerance)
            let object = event.data.object
            switch event.kind {
            case .completed, .succeeded:
                guard Swift.String(object["metadata"]["sale"] as JSON?) == Licensing.Checkout.sale else {
                    self = .other
                    return
                }
                self = try Self(paid: event, company: company)

            case .paid:
                let details = object["parent"]["subscription_details"]
                guard (Swift.String(details["subscription"] as JSON?) ?? Swift.String(object["subscription"] as JSON?)) != nil else {
                    self = .other
                    return
                }
                let marks = [details["metadata"]["sale"], object["subscription_details"]["metadata"]["sale"]].compactMap { Swift.String($0 as JSON?) }
                guard marks.contains(Licensing.Checkout.sale) else {
                    self = .other
                    return
                }
                self = try Self(received: event)

            case .deleted:
                guard Swift.String(object["metadata"]["sale"] as JSON?) == Licensing.Checkout.sale else {
                    self = .other
                    return
                }
                let subscription: Stripe.Subscription
                do throws(JSON.Error) {
                    subscription = try event.object()
                } catch {
                    throw .malformed
                }
                self = .ended(subscription: subscription.id)

            case .refunded:
                let charge: Stripe.Charge
                do throws(JSON.Error) {
                    charge = try event.object()
                } catch {
                    throw .malformed
                }
                guard let intent = charge.paymentIntent?.id, charge.amountRefunded > 0 else {
                    self = .other
                    return
                }
                self = .refunded(intent: intent, total: Cardinal(UInt(clamping: charge.amountRefunded)), test: !event.livemode)

            case .disputed, .declined, .settled, .charged, .refused, .added, .altered, .removed, nil:
                self = .other
            }
        }

        init(paid event: Stripe.Event, company key: Swift.String) throws(Licensing.Checkout.Failure) {
            let session: Stripe.CheckoutSession
            do throws(JSON.Error) {
                session = try event.object()
            } catch {
                throw .malformed
            }
            guard session.paymentStatus == .paid || session.paymentStatus == .noPaymentRequired else {
                self = .other
                return
            }
            guard let email = session.customerDetails?.email,
                let plan = session.metadata?["plan"],
                let term = session.metadata?["term"].flatMap(Licensing.Grant.Term.init(rawValue:)),
                let amount = session.amountTotal,
                let currency = session.currency?.value
            else { throw .malformed }
            let company = session.customFields.first { $0.key == key }?.text?.value
            self = .paid(
                .init(
                    payment: session.id,
                    licensee: [company, session.customerDetails?.name].compactMap { $0 }.first { !$0.isEmpty } ?? email,
                    email: Licensing.Email(email),
                    plan: plan,
                    term: term,
                    amount: Cardinal(UInt(clamping: amount)),
                    tax: Cardinal(UInt(clamping: session.totalDetails?.amountTax ?? 0)),
                    currency: currency,
                    subscription: session.subscription?.id,
                    test: !event.livemode,
                    holder: session.metadata?["holder"],
                    customer: session.customer?.id,
                    intent: session.paymentIntent?.id
                )
            )
        }

        init(received event: Stripe.Event) throws(Licensing.Checkout.Failure) {
            let invoice: Stripe.Invoice
            do throws(JSON.Error) {
                invoice = try event.object()
            } catch {
                throw .malformed
            }
            guard let subscription = invoice.parent?.subscriptionDetails?.subscription ?? invoice.subscription, let currency = invoice.currency.value else { throw .malformed }
            self = .received(
                id: invoice.id,
                subscription: subscription.id,
                amount: Cardinal(UInt(clamping: invoice.amountPaid)),
                tax: Cardinal(UInt(clamping: invoice.amountPaid - (invoice.totalExcludingTax ?? invoice.amountPaid))),
                currency: currency,
                test: !event.livemode
            )
        }
    }
#endif
