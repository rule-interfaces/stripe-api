public import Form
public import JSON

extension Stripe {
    public static let origins: [String] = ["https://files.stripe.com", "https://meter-events.stripe.com"]
}

extension Stripe {
    public static func read<C: Form.Coding>(_ coder: C, _ node: Form.Node) -> C.Output? {
        var node = node
        do throws(C.Failure) {
            return try coder.parse(&node)
        } catch {
            return nil
        }
    }
}

extension Stripe {
    public static func has(_ json: JSON, _ keys: [String]) -> Bool {
        let present = Swift.Set((json.object ?? []).map(\.key))
        return keys.allSatisfy(present.contains)
    }
}

extension Stripe {
    public struct Choices<Output>: Sendable {
        let read: @Sendable (Form.Node) throws(Form.Error) -> Output
        let write: @Sendable (Output, inout Form.Node) throws(Form.Error) -> Void

        public init(
            read: @escaping @Sendable (Form.Node) throws(Form.Error) -> Output,
            write: @escaping @Sendable (Output, inout Form.Node) throws(Form.Error) -> Void
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension Stripe.Choices: Form.Coding {
    public typealias Input = Form.Node
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Output { try read(input) }

    public func serialize(_ output: borrowing Output, into buffer: inout Form.Node) throws(Form.Error) { try write(copy output, &buffer) }
}

extension Stripe {
    public struct Alternatives<Output>: Sendable {
        let read: @Sendable (JSON) throws(JSON.Error) -> Output
        let write: @Sendable (Output) throws(JSON.Error) -> JSON

        public init(
            read: @escaping @Sendable (JSON) throws(JSON.Error) -> Output,
            write: @escaping @Sendable (Output) throws(JSON.Error) -> JSON
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension Stripe.Alternatives: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Output { try read(try JSON.coder.parse(&input)) }

    public func serialize(_ output: borrowing Output, into buffer: inout [UInt8]) throws(JSON.Error) {
        JSON.Encode.encode(try write(copy output).value, into: &buffer)
    }
}

extension Stripe {
    public enum Change<Value: Hashable & Sendable>: Hashable, Sendable {
        case removed
        case set(Value)
    }
}

extension Stripe.Change: Form.Coded where Value: Form.Coded {
    public struct Fields: Form.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var fields: Fields { Fields() }
}

extension Stripe.Change.Fields {
    public typealias Input = Form.Node
    public typealias Output = Stripe.Change<Value>
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public var shape: Form.Shape {
        var trail = Form.Shape.Trail()
        return shape(in: &trail)
    }

    public func shape(in trail: inout Form.Shape.Trail) -> Form.Shape { .removable(Value.fields.shape(in: &trail)) }

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Stripe.Change<Value> {
        input == .value("") ? .removed : .set(try Value.fields.parse(&input))
    }

    public func serialize(_ output: borrowing Stripe.Change<Value>, into buffer: inout Form.Node) throws(Form.Error) {
        switch copy output {
        case .removed: buffer = .value("")
        case .set(let value): try Value.fields.serialize(value, into: &buffer)
        }
    }
}

extension Stripe {
    public struct Looped<Value: Hashable & Sendable & Form.Coded>: Hashable, Sendable, Form.Coded {
        private var storage: [Value]

        public init(_ value: Value) { storage = [value] }
    }
}

extension Stripe.Looped {
    public var value: Value {
        get { storage[0] }
        set { storage[0] = newValue }
    }
}

extension Stripe.Looped {
    public struct Fields: Form.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var fields: Fields { Fields() }
}

extension Stripe.Looped.Fields {
    public typealias Input = Form.Node
    public typealias Output = Stripe.Looped<Value>
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Stripe.Looped<Value> { .init(try Value.fields.parse(&input)) }

    public func serialize(_ output: borrowing Stripe.Looped<Value>, into buffer: inout Form.Node) throws(Form.Error) {
        try Value.fields.serialize(output.value, into: &buffer)
    }
}

extension Stripe {
    // TRACKING: rule-codes/toolchain-issues#148. Swift 6.4.x crashes on a generic enum with an indirect case in a consumed input.
    public struct Indirect<Value: Hashable & Sendable & JSON.Coded>: Hashable, Sendable, JSON.Coded {
        private var storage: [Value]

        public init(_ value: Value) { storage = [value] }
    }
}

extension Stripe.Indirect {
    public var value: Value {
        get { storage[0] }
        set { storage[0] = newValue }
    }
}

extension Stripe.Indirect {
    public struct Codec: JSON.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var coder: Codec { Codec() }
}

extension Stripe.Indirect.Codec {
    public typealias Input = JSON.Span.Stream
    public typealias Output = Stripe.Indirect<Value>
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Stripe.Indirect<Value> { .init(try Value.coder.parse(&input)) }

    public func serialize(_ output: borrowing Stripe.Indirect<Value>, into buffer: inout [UInt8]) throws(JSON.Error) {
        try Value.coder.serialize(output.value, into: &buffer)
    }
}

extension Stripe {
    public enum Expandable<Value: Hashable & Sendable & JSON.Coded>: Hashable, Sendable, JSON.Coded {
        case id(String)
        case object(Stripe.Indirect<Value>)
    }
}

extension Stripe.Expandable {
    public struct Codec: JSON.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var coder: Codec { Codec() }
}

extension Stripe.Expandable.Codec {
    public typealias Input = JSON.Span.Stream
    public typealias Output = Stripe.Expandable<Value>
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Stripe.Expandable<Value> {
        let json = try JSON.coder.parse(&input)
        return json.isString ? .id(try String.coder.parse(json: json)) : .object(.init(try Value.coder.parse(json: json)))
    }

    public func serialize(_ output: borrowing Stripe.Expandable<Value>, into buffer: inout [UInt8]) throws(JSON.Error) {
        switch copy output {
        case .id(let id): try String.coder.serialize(id, into: &buffer)
        case .object(let object): try Value.coder.serialize(object.value, into: &buffer)
        }
    }
}
