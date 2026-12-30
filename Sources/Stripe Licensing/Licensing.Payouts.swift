#if Licensing
    import Cardinal
    import Email
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_3986
    public import Licensing
    public import Stripe
    import Time

    extension Licensing.Payouts {
        public static func stripe(_ stripe: Stripe.API) -> Self {
            Self(
                open: { input throws(Licensing.Payout.Failure) in
                    guard let email = input.email.address else { throw .malformed }
                    do throws(Stripe.Failure) {
                        return try await Stripe.Path(stripe).accounts.create(
                            capabilities: .init(transfers: .init(requested: true)),
                            email: email.address,
                            metadata: .set([Self.payee: input.payee.description]),
                            type: .express,
                            idempotencyKey: "payee-" + input.payee.description
                        ).id
                    } catch {
                        throw Licensing.Payout.Failure(error)
                    }
                },
                onboard: { input throws(Licensing.Payout.Failure) in
                    guard let back = Licensing.Checkout.address(input.back), let again = Licensing.Checkout.address(input.again) else {
                        throw .malformed
                    }
                    let link: Stripe.AccountLink
                    do throws(Stripe.Failure) {
                        link = try await Stripe.Path(stripe).accountLinks.create(
                            account: input.account,
                            type: .accountOnboarding,
                            refreshUrl: again.value,
                            returnUrl: back.value
                        )
                    } catch {
                        throw Licensing.Payout.Failure(error)
                    }
                    guard let address = Licensing.Checkout.address(link.url), address.scheme?.value == "https" else { throw .malformed }
                    return address.description
                },
                ready: { input throws(Licensing.Payout.Failure) in
                    do throws(Stripe.Failure) {
                        return try await Stripe.Path(stripe).account(input.account).get().payoutsEnabled == true
                    } catch {
                        throw Licensing.Payout.Failure(error)
                    }
                },
                pay: { input throws(Licensing.Payout.Failure) in
                    try await Self.pay(input.payout, to: input.account, over: stripe)
                }
            )
        }

        public static func stripe(key: Swift.String, over client: HTTP.Client) -> Self {
            guard let stripe = Licensing.Checkout.api(key: key, over: client) else {
                return Self(
                    open: { _ throws(Licensing.Payout.Failure) in throw .unavailable(0) },
                    onboard: { _ throws(Licensing.Payout.Failure) in throw .unavailable(0) },
                    ready: { _ throws(Licensing.Payout.Failure) in throw .unavailable(0) },
                    pay: { _ throws(Licensing.Payout.Failure) in throw .unavailable(0) }
                )
            }
            return Self.stripe(stripe)
        }

        static func pay(_ payout: Licensing.Payout, to account: Swift.String, over stripe: Stripe.API) async throws(Licensing.Payout.Failure) -> Swift.String {
            guard payout.amount > 0 else { throw .malformed }
            do throws(Stripe.Failure) {
                return try await Stripe.Path(stripe).transfers.create(
                    currency: Stripe.currency(payout.currency),
                    destination: account,
                    amount: Swift.Int64(clamping: UInt(payout.amount)),
                    metadata: [
                        Self.creator: payout.creator.description,
                        "from": "\(payout.period.from.seconds)",
                        "until": "\(payout.period.until.seconds)",
                        "receipts": "\(Swift.Set(payout.shares.map(\.receipt)).count)",
                    ],
                    transferGroup: "payout-\(payout.period.from.seconds)-\(payout.period.until.seconds)",
                    idempotencyKey: payout.key
                ).id
            } catch {
                throw Licensing.Payout.Failure(error)
            }
        }

        static let creator = "creator"
        static let payee = "payee"
    }
#endif
