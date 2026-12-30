extension Stripe.Expandable where Value: Identifiable, Value.ID == String {
    public var id: String {
        switch self {
        case .id(let id): id
        case .object(let object): object.value.id
        }
    }
}

extension Stripe.Expandable {
    public var object: Value? {
        switch self {
        case .id: nil
        case .object(let object): object.value
        }
    }
}
