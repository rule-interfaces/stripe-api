public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportingReportType: Hashable, Sendable, JSON.Coded {
        public var dataAvailableEnd: Int64
        public var dataAvailableStart: Int64
        public var id: String
        public var livemode: Bool
        public var name: String
        public let object: Stripe.ReportingReportType.Object
        public var updated: Int64
        public var version: Int64
        public var defaultColumns: [String]?

        public init(dataAvailableEnd: Int64, dataAvailableStart: Int64, id: String, livemode: Bool, name: String, updated: Int64, version: Int64, defaultColumns: [String]? = nil) {
            self.dataAvailableEnd = dataAvailableEnd
            self.dataAvailableStart = dataAvailableStart
            self.id = id
            self.livemode = livemode
            self.name = name
            self.updated = updated
            self.version = version
            self.defaultColumns = defaultColumns
            self.object = .reportingReportType
        }

        private init(
            dataAvailableEnd: Int64,
            dataAvailableStart: Int64,
            id: String,
            livemode: Bool,
            name: String,
            object: Stripe.ReportingReportType.Object,
            updated: Int64,
            version: Int64,
            defaultColumns: [String]?
        ) {
            self.dataAvailableEnd = dataAvailableEnd
            self.dataAvailableStart = dataAvailableStart
            self.id = id
            self.livemode = livemode
            self.name = name
            self.object = object
            self.updated = updated
            self.version = version
            self.defaultColumns = defaultColumns
        }
    }
}

extension Stripe.ReportingReportType.Object {
    public var description: String { rawValue }
}

extension Stripe.ReportingReportType {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reportingReportType = "reporting.report_type"
    }
}
