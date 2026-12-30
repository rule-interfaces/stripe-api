public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileLink: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var expired: Bool
        public var file: Stripe.Expandable<Stripe.File>
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.FileLink.Object
        public var expiresAt: Int64?
        public var url: String?

        public init(created: Int64, expired: Bool, file: Stripe.Expandable<Stripe.File>, id: String, livemode: Bool, metadata: [String: String], expiresAt: Int64? = nil, url: String? = nil) {
            self.created = created
            self.expired = expired
            self.file = file
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.expiresAt = expiresAt
            self.url = url
            self.object = .fileLink
        }

        private init(
            created: Int64,
            expired: Bool,
            file: Stripe.Expandable<Stripe.File>,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.FileLink.Object,
            expiresAt: Int64?,
            url: String?
        ) {
            self.created = created
            self.expired = expired
            self.file = file
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.expiresAt = expiresAt
            self.url = url
        }
    }
}

extension Stripe.FileLink.Object {
    public var description: String { rawValue }
}

extension Stripe.FileLink {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileLink = "file_link"
    }
}
