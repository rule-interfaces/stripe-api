import Stripe

extension Swift.Array where Element: Identifiable, Element.ID == String {
    func held(_ id: String, _ kind: String) throws(Stripe.Failure) -> Element {
        guard let element = first(where: { $0.id == id }) else { throw .refused(.missing(id, kind: kind), .notFound) }
        return element
    }

    func page(after id: String?, limit: Int64?) -> (data: [Element], hasMore: Bool) {
        let start = id.flatMap { after in firstIndex { $0.id == after }.map { $0 + 1 } } ?? 0
        let rest = self[start...]
        let count = Int(clamping: limit ?? 10)
        return ([Element](rest.prefix(count)), rest.count > count)
    }
}
