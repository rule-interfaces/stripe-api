public import JSON
public import Stripe

extension Stripe {
    public enum Example {}
}

extension Stripe.Example {
    public static func text(_ sparse: String, of kind: Kind) -> String {
        completed(sparse, of: kind).serialize()
    }

    public static func value<Value: JSON.Coded>(_ sparse: String, of kind: Kind) throws(JSON.Error) -> Value {
        try Value.coder.parse(text(sparse, of: kind))
    }

    public static func event(_ sparse: String) -> String {
        do throws(JSON.Error) {
            _ = try JSON.parse(sparse)
        } catch {
            return sparse
        }
        let event = completed(sparse, of: .event)
        guard let type = String(event["type"] as JSON?), let kind = Kind(event: type) else { return event.serialize() }
        let object = completed(event["data"]["object"], over: json(kind.sample))
        let whole = filled(object, as: kind.shape, within: [:])
        return completed(.object([("data", .object([("object", whole)]))]), over: event).serialize()
    }

    static func made<Value: JSON.Coded>(_ sparse: String = "{}", as kind: Kind) -> Value {
        do throws(JSON.Error) {
            return try value(sparse, of: kind)
        } catch {
            preconditionFailure("the example of \(kind) does not fit its type: \(error)")
        }
    }
}

extension Stripe.Example.Kind {
    init?(event type: String) {
        switch true {
        case type.hasPrefix("checkout.session."): self = .checkoutSession
        case type.hasPrefix("invoice."): self = .invoice
        case type.hasPrefix("customer.subscription."): self = .subscription
        case type.hasPrefix("payment_intent."): self = .paymentIntent
        case type.hasPrefix("charge.dispute."): self = .dispute
        case type.hasPrefix("charge."): self = .charge
        default: return nil
        }
    }
}

extension Stripe.Example {
    private static func completed(_ sparse: String, of kind: Kind) -> JSON {
        filled(completed(json(sparse), over: json(kind.sample)), as: kind.shape, within: [:])
    }

    private static func completed(_ stated: JSON, over base: JSON?) -> JSON {
        if let elements = stated.array { return .array(elements.map { completed($0, over: nil) }) }
        guard let members = stated.object else { return stated }
        let own = String(stated["object"] as JSON?).flatMap(Kind.init(rawValue:))
        let whole = (own.map { json($0.sample) } ?? base)?.object ?? []
        let keys = Set(members.map(\.key))
        let bases = Dictionary(whole.map { ($0.key, $0.value) }, uniquingKeysWith: { first, _ in first })
        let given = members.map { member in (member.key, completed(member.value, over: bases[member.key])) }
        let object = JSON.object(given + whole.filter { !keys.contains($0.key) }.map { ($0.key, $0.value) })
        return own.map { filled(object, as: $0.shape, within: [:]) } ?? object
    }

    private static func json(_ text: String) -> JSON {
        do throws(JSON.Error) {
            return try JSON.parse(text)
        } catch {
            preconditionFailure("an example is not JSON: \(error)")
        }
    }
}

extension Stripe.Example {

    private static func filled(_ json: JSON, as shape: JSON.Shape, within named: [String: JSON.Shape]) -> JSON {
        switch shape {
        case .named(let name, let shape):
            return filled(json, as: shape, within: named.merging([name: shape]) { $1 })

        case .reference(let name):
            return named[name].map { filled(json, as: $0, within: named) } ?? json

        case .optional(let shape):
            return json.isNull ? json : filled(json, as: shape, within: named)

        case .array(let shape):
            return json.array.map { .array($0.map { filled($0, as: shape, within: named) }) } ?? json

        case .dictionary(let shape):
            return json.object.map { .object($0.map { ($0.key, filled($0.value, as: shape, within: named)) }) } ?? json

        case .object(let members):
            guard let stated = json.object else { return json }
            let shapes = Dictionary(members.map { ($0.key, $0.shape) }) { first, _ in first }
            let keys = Set(stated.map(\.key))
            let given = stated.map { member in (member.key, shapes[member.key].map { filled(member.value, as: $0, within: named) } ?? member.value) }
            let missing = members.filter { $0.isRequired && !keys.contains($0.key) }
            return .object(given + missing.map { ($0.key, blank($0.shape, within: named)) })

        case .union(let shapes):
            guard let key = json.object?.first?.key else { return json }
            let shape = shapes.first { shape in
                guard case .object(let members) = shape else { return false }
                return members.contains { $0.key == key }
            }
            return shape.map { filled(json, as: $0, within: named) } ?? json

        case .any, .string, .boolean, .integer, .number, .choice:
            return json
        }
    }

    private static func blank(_ shape: JSON.Shape, within named: [String: JSON.Shape]) -> JSON {
        switch shape {
        case .any, .optional: .null
        case .string: .string("")
        case .boolean: .bool(false)
        case .integer, .number: .number(0)
        case .array: .array([])
        case .dictionary: .object([])
        case .object: filled(.object([]), as: shape, within: named)
        case .named(let name, let shape): blank(shape, within: named.merging([name: shape]) { $1 })
        case .reference(let name): named[name].map { blank($0, within: named) } ?? .null
        case .choice(let values): .string(values.first ?? "")
        case .union(let shapes): shapes.first.map { blank($0, within: named) } ?? .null
        }
    }
}
