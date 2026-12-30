public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledQueryRun: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var dataLoadTime: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.ScheduledQueryRun.Object
        public var resultAvailableUntil: Int64
        public var sql: String
        public var status: String
        public var title: String
        public var error: Stripe.SigmaScheduledQueryRunError?
        public var file: Stripe.File?

        public init(
            created: Int64,
            dataLoadTime: Int64,
            id: String,
            livemode: Bool,
            resultAvailableUntil: Int64,
            sql: String,
            status: String,
            title: String,
            error: Stripe.SigmaScheduledQueryRunError? = nil,
            file: Stripe.File? = nil
        ) {
            self.created = created
            self.dataLoadTime = dataLoadTime
            self.id = id
            self.livemode = livemode
            self.resultAvailableUntil = resultAvailableUntil
            self.sql = sql
            self.status = status
            self.title = title
            self.error = error
            self.file = file
            self.object = .scheduledQueryRun
        }

        private init(
            created: Int64,
            dataLoadTime: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.ScheduledQueryRun.Object,
            resultAvailableUntil: Int64,
            sql: String,
            status: String,
            title: String,
            error: Stripe.SigmaScheduledQueryRunError?,
            file: Stripe.File?
        ) {
            self.created = created
            self.dataLoadTime = dataLoadTime
            self.id = id
            self.livemode = livemode
            self.object = object
            self.resultAvailableUntil = resultAvailableUntil
            self.sql = sql
            self.status = status
            self.title = title
            self.error = error
            self.file = file
        }
    }
}

extension Stripe.ScheduledQueryRun.Object {
    public var description: String { rawValue }
}

extension Stripe.ScheduledQueryRun {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduledQueryRun = "scheduled_query_run"
    }
}
