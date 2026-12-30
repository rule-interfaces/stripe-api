#if Licensing
    import Cardinal
    import Email
    import IETF_RFC_3986
    import Licensing
    import Stripe

    extension Stripe.API.Checkout.Sessions.Request.Create {

        // SOURCE: https://docs.stripe.com/api/checkout/sessions/create, success_url
        static var session: String { "{CHECKOUT_SESSION_ID}" }

        init?(
            _ purchase: Licensing.Purchase,
            taxCode: String,
            company: CustomFields,
            billingAddress: BillingAddressCollection,
            managedPayments: ManagedPayments
        ) {
            guard let paid = Licensing.Checkout.address(purchase.paid),
                let left = Licensing.Checkout.address(purchase.left)
            else { return nil }
            let email: Email.Address?
            if let written = purchase.email {
                guard let address = written.address else { return nil }
                email = address
            } else {
                email = nil
            }
            var company = company
            if let name = purchase.company, company.type == .text {
                company.text = .init(defaultValue: name)
            }
            var metadata = ["sale": Licensing.Checkout.sale, "plan": purchase.plan, "term": purchase.term.rawValue]
            metadata["holder"] = purchase.holder
            let isYearly = purchase.term == .yearly
            self.init(
                billingAddressCollection: billingAddress,
                cancelUrl: left.value,
                customFields: [company],
                customerCreation: isYearly ? nil : .always,
                customerEmail: email?.address,
                lineItems: [
                    .init(
                        priceData: .init(
                            currency: Stripe.currency(purchase.currency),
                            productData: .init(name: purchase.label, taxCode: taxCode),
                            recurring: isYearly ? .init(interval: .year) : nil,
                            unitAmount: Int64(clamping: UInt(purchase.amount))
                        ),
                        quantity: 1
                    )
                ],
                managedPayments: managedPayments,
                metadata: metadata,
                mode: isYearly ? .subscription : .payment,
                subscriptionData: isYearly ? .init(metadata: ["sale": Licensing.Checkout.sale]) : nil,
                successUrl: paid.value + Self.session
            )
        }
    }

    extension Stripe.API.Checkout.Sessions.Request.Create {
        init?(
            _ offer: Licensing.Subscription.Offer,
            billingAddress: BillingAddressCollection,
            managedPayments: ManagedPayments
        ) {
            guard let paid = Licensing.Checkout.address(offer.paid), let left = Licensing.Checkout.address(offer.left) else { return nil }
            let metadata = ["sale": Licensing.Meter.sale, "holder": offer.holder, "price": offer.price]
            self.init(
                billingAddressCollection: billingAddress,
                cancelUrl: left.value,
                lineItems: [.init(price: offer.price)],
                managedPayments: managedPayments,
                metadata: metadata,
                mode: .subscription,
                subscriptionData: .init(metadata: metadata),
                successUrl: paid.value
            )
        }
    }
#endif
