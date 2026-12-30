public import JSON

extension Stripe.Event {
    public var kind: Kind? { Kind(rawValue: type) }

    public func object<Object: JSON.Coded>(_ type: Object.Type = Object.self) throws(JSON.Error) -> Object {
        try Object.coder.parse(json: data.object)
    }
}

extension Stripe.Event {
    public init(_ body: [UInt8]) throws(Stripe.Webhook.Failure) {
        do throws(JSON.Error) {
            self = try body.span.bytes { (bytes: borrowing Swift.Span<Byte>) throws(JSON.Error) in try Stripe.Event.coder.parse(bytes) }
        } catch {
            throw .unreadable
        }
    }
}
