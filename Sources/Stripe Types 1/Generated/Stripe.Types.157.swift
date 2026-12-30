public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoSessionMatchingOptions: Hashable, Sendable, JSON.Coded {
        public var dob: Stripe.GelatoSessionMatchingOptions.Dob?
        public var name: Stripe.GelatoSessionMatchingOptions.Name?

        public init(dob: Stripe.GelatoSessionMatchingOptions.Dob? = nil, name: Stripe.GelatoSessionMatchingOptions.Name? = nil) {
            self.dob = dob
            self.name = name
        }
    }
}

extension Stripe.GelatoSessionMatchingOptions.Dob {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "similar": .similar
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .similar: "similar"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoSessionMatchingOptions.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "similar": .similar
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .similar: "similar"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoSessionMatchingOptions {
    public enum Dob: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case similar
        case other(String)
    }
}

extension Stripe.GelatoSessionMatchingOptions {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case similar
        case other(String)
    }
}
