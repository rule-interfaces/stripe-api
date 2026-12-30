#if Traffic
    import Cardinal
    import Money
    import Stripe
    import Time
    import Traffic

    extension Traffic.Ledger.Entry {
        init(_ booking: Stripe.BalanceTransaction, kind: Traffic.Ledger.Kind, channel: Traffic.Channel, count: Cardinal) {
            self.init(
                at: Time.Instant(secondsSinceUnixEpoch: booking.created),
                kind: kind,
                channel: channel,
                count: count,
                money: Money(stripe: booking.net, in: booking.currency)
            )
        }
    }
#endif
