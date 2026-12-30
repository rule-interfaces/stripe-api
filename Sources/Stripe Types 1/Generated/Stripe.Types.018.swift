public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceRenderingTemplate: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.InvoiceRenderingTemplate.Object
        public var status: Stripe.InvoiceRenderingTemplate.Status
        public var version: Int64
        public var metadata: [String: String]?
        public var nickname: String?

        public init(created: Int64, id: String, livemode: Bool, status: Stripe.InvoiceRenderingTemplate.Status, version: Int64, metadata: [String: String]? = nil, nickname: String? = nil) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.status = status
            self.version = version
            self.metadata = metadata
            self.nickname = nickname
            self.object = .invoiceRenderingTemplate
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.InvoiceRenderingTemplate.Object,
            status: Stripe.InvoiceRenderingTemplate.Status,
            version: Int64,
            metadata: [String: String]?,
            nickname: String?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.version = version
            self.metadata = metadata
            self.nickname = nickname
        }
    }
}

extension Stripe.InvoiceRenderingTemplate.Object {
    public var description: String { rawValue }
}

extension Stripe.InvoiceRenderingTemplate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Stripe.InvoiceRenderingTemplate {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invoiceRenderingTemplate = "invoice_rendering_template"
    }
}

extension Stripe.InvoiceRenderingTemplate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}
