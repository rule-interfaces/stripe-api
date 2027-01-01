extension Stripe.Expandable where Value: Identifiable, Value.ID == String {
    public var id: String {
        switch self {
        case .id(let id): id
        case .object(let object): object.value.id
        }
    }
}
