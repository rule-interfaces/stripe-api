#if Licensing
    import Cardinal
    import Licensing
    import Stripe

    extension Licensing.Checkout.Settled {
        init(_ reference: Reference, asking stripe: Stripe.API) async throws(Licensing.Checkout.Failure) {
            switch reference {
            case .intent(let id):
                self = try await Self(intent: id, asking: stripe)

            case .invoice(let id):
                let invoice: Stripe.Invoice
                do throws(Stripe.Failure) {
                    invoice = try await Stripe.Path(stripe).invoice(id).get(expand: ["payments"])
                } catch {
                    throw Licensing.Checkout.Failure(error)
                }
                guard let payments = invoice.payments else { throw .malformed }
                guard let intent = payments.data.first(where: { $0.status == "paid" && $0.payment.paymentIntent != nil })?.payment.paymentIntent?.id else {
                    self.init(intent: nil, fee: .zero)
                    return
                }
                self = try await Self(intent: intent, asking: stripe)
            }
        }

        private init(intent id: Swift.String, asking stripe: Stripe.API) async throws(Licensing.Checkout.Failure) {
            let intent: Stripe.PaymentIntent
            do throws(Stripe.Failure) {
                intent = try await Stripe.Path(stripe).paymentIntent(id).get(expand: ["latest_charge.balance_transaction"])
            } catch {
                throw Licensing.Checkout.Failure(error)
            }
            guard let charge = intent.latestCharge?.object, let transaction = charge.balanceTransaction?.object else {
                throw .unavailable(0)
            }
            var fee = transaction.fee
            if transaction.currency != charge.currency, let rate = transaction.exchangeRate, rate > 0 {
                fee = Int64((Double(fee) / rate).rounded())
            }
            self.init(intent: id, fee: Cardinal(UInt(clamping: fee)))
        }
    }
#endif
