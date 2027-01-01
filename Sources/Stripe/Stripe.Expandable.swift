extension Stripe.Expandable {
    public var object: Value? {
        switch self {
        case .id: nil
        case .object(let object): object.value
        }
    }
}
