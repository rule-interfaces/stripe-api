public import Cardinal

extension Stripe.Subscription {
    public var quantity: Cardinal? {
        get throws(Cardinal.Error) {
            guard !items.data.isEmpty else { return nil }
            var sum = Cardinal.zero
            for quantity in items.data.lazy.compactMap({ $0.quantity }) { sum = try sum.add.exact(Cardinal(UInt(clamping: quantity))) }
            return sum
        }
    }

    public var period: Period {
        Period(end: items.data.compactMap({ $0.currentPeriodEnd }).max())
    }
}
