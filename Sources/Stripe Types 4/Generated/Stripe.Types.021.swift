public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2CoreEventDestination: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var enabledEvents: [String]
        public var eventPayload: Stripe.V2CoreEventDestination.EventPayload
        public var id: String
        public var livemode: Bool
        public var name: String
        public let object: Stripe.V2CoreEventDestination.Object
        public var status: Stripe.V2CoreEventDestination.Status
        public var type: Stripe.V2CoreEventDestination.TypeValue
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var amazonEventbridge: Stripe.V2CoreEventDestination.AmazonEventbridge?
        public var azureEventGrid: Stripe.V2CoreEventDestination.AzureEventGrid?
        public var eventsFrom: [String]?
        public var metadata: [String: String]?
        public var snapshotApiVersion: String?
        public var statusDetails: Stripe.V2CoreEventDestination.StatusDetails?
        public var webhookEndpoint: Stripe.V2CoreEventDestination.WebhookEndpoint?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            enabledEvents: [String],
            eventPayload: Stripe.V2CoreEventDestination.EventPayload,
            id: String,
            livemode: Bool,
            name: String,
            status: Stripe.V2CoreEventDestination.Status,
            type: Stripe.V2CoreEventDestination.TypeValue,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            amazonEventbridge: Stripe.V2CoreEventDestination.AmazonEventbridge? = nil,
            azureEventGrid: Stripe.V2CoreEventDestination.AzureEventGrid? = nil,
            eventsFrom: [String]? = nil,
            metadata: [String: String]? = nil,
            snapshotApiVersion: String? = nil,
            statusDetails: Stripe.V2CoreEventDestination.StatusDetails? = nil,
            webhookEndpoint: Stripe.V2CoreEventDestination.WebhookEndpoint? = nil
        ) {
            self.created = created
            self.description = description
            self.enabledEvents = enabledEvents
            self.eventPayload = eventPayload
            self.id = id
            self.livemode = livemode
            self.name = name
            self.status = status
            self.type = type
            self.updated = updated
            self.amazonEventbridge = amazonEventbridge
            self.azureEventGrid = azureEventGrid
            self.eventsFrom = eventsFrom
            self.metadata = metadata
            self.snapshotApiVersion = snapshotApiVersion
            self.statusDetails = statusDetails
            self.webhookEndpoint = webhookEndpoint
            self.object = .v2CoreEventDestination
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            enabledEvents: [String],
            eventPayload: Stripe.V2CoreEventDestination.EventPayload,
            id: String,
            livemode: Bool,
            name: String,
            object: Stripe.V2CoreEventDestination.Object,
            status: Stripe.V2CoreEventDestination.Status,
            type: Stripe.V2CoreEventDestination.TypeValue,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            amazonEventbridge: Stripe.V2CoreEventDestination.AmazonEventbridge?,
            azureEventGrid: Stripe.V2CoreEventDestination.AzureEventGrid?,
            eventsFrom: [String]?,
            metadata: [String: String]?,
            snapshotApiVersion: String?,
            statusDetails: Stripe.V2CoreEventDestination.StatusDetails?,
            webhookEndpoint: Stripe.V2CoreEventDestination.WebhookEndpoint?
        ) {
            self.created = created
            self.description = description
            self.enabledEvents = enabledEvents
            self.eventPayload = eventPayload
            self.id = id
            self.livemode = livemode
            self.name = name
            self.object = object
            self.status = status
            self.type = type
            self.updated = updated
            self.amazonEventbridge = amazonEventbridge
            self.azureEventGrid = azureEventGrid
            self.eventsFrom = eventsFrom
            self.metadata = metadata
            self.snapshotApiVersion = snapshotApiVersion
            self.statusDetails = statusDetails
            self.webhookEndpoint = webhookEndpoint
        }
    }
}

extension Stripe.V2CoreEventDestination.AmazonEventbridge.AwsEventSourceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "deleted": .deleted
            case "pending": .pending
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .deleted: "deleted"
        case .pending: "pending"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreEventDestination.AmazonEventbridge {
    public enum AwsEventSourceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleted
        case pending
        case unknown
        case other(String)
    }
}

extension Stripe.V2CoreEventDestination.AzureEventGrid.AzurePartnerTopicStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "activated": .activated
            case "deleted": .deleted
            case "never_activated": .neverActivated
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activated: "activated"
        case .deleted: "deleted"
        case .neverActivated: "never_activated"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreEventDestination.AzureEventGrid {
    public enum AzurePartnerTopicStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activated
        case deleted
        case neverActivated
        case unknown
        case other(String)
    }
}

extension Stripe.V2CoreEventDestination.EventPayload {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "snapshot": .snapshot
            case "thin": .thin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .snapshot: "snapshot"
        case .thin: "thin"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreEventDestination.Object {
    public var description: String { rawValue }
}

extension Stripe.V2CoreEventDestination.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreEventDestination.StatusDetails.Disabled.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_aws_event_source_exists": .noAwsEventSourceExists
            case "no_azure_partner_topic_exists": .noAzurePartnerTopicExists
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noAwsEventSourceExists: "no_aws_event_source_exists"
        case .noAzurePartnerTopicExists: "no_azure_partner_topic_exists"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreEventDestination.StatusDetails.Disabled {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noAwsEventSourceExists
        case noAzurePartnerTopicExists
        case user
        case other(String)
    }
}

extension Stripe.V2CoreEventDestination.StatusDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disabled: Hashable, Sendable, JSON.Coded {
        public var reason: Stripe.V2CoreEventDestination.StatusDetails.Disabled.Reason

        public init(reason: Stripe.V2CoreEventDestination.StatusDetails.Disabled.Reason) {
            self.reason = reason
        }
    }
}

extension Stripe.V2CoreEventDestination.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amazon_eventbridge": .amazonEventbridge
            case "azure_event_grid": .azureEventGrid
            case "webhook_endpoint": .webhookEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazonEventbridge: "amazon_eventbridge"
        case .azureEventGrid: "azure_event_grid"
        case .webhookEndpoint: "webhook_endpoint"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreEventDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonEventbridge: Hashable, Sendable, JSON.Coded {
        public var awsAccountId: String
        public var awsEventSourceArn: String
        public var awsEventSourceStatus: Stripe.V2CoreEventDestination.AmazonEventbridge.AwsEventSourceStatus

        public init(awsAccountId: String, awsEventSourceArn: String, awsEventSourceStatus: Stripe.V2CoreEventDestination.AmazonEventbridge.AwsEventSourceStatus) {
            self.awsAccountId = awsAccountId
            self.awsEventSourceArn = awsEventSourceArn
            self.awsEventSourceStatus = awsEventSourceStatus
        }
    }
}

extension Stripe.V2CoreEventDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureEventGrid: Hashable, Sendable, JSON.Coded {
        public var azurePartnerTopicName: String
        public var azurePartnerTopicStatus: Stripe.V2CoreEventDestination.AzureEventGrid.AzurePartnerTopicStatus
        public var azureRegion: String
        public var azureResourceGroupName: String
        public var azureSubscriptionId: String

        public init(
            azurePartnerTopicName: String,
            azurePartnerTopicStatus: Stripe.V2CoreEventDestination.AzureEventGrid.AzurePartnerTopicStatus,
            azureRegion: String,
            azureResourceGroupName: String,
            azureSubscriptionId: String
        ) {
            self.azurePartnerTopicName = azurePartnerTopicName
            self.azurePartnerTopicStatus = azurePartnerTopicStatus
            self.azureRegion = azureRegion
            self.azureResourceGroupName = azureResourceGroupName
            self.azureSubscriptionId = azureSubscriptionId
        }
    }
}

extension Stripe.V2CoreEventDestination {
    public enum EventPayload: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case snapshot
        case thin
        case other(String)
    }
}

extension Stripe.V2CoreEventDestination {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2CoreEventDestination = "v2.core.event_destination"
    }
}

extension Stripe.V2CoreEventDestination {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension Stripe.V2CoreEventDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var disabled: Stripe.V2CoreEventDestination.StatusDetails.Disabled?

        public init(disabled: Stripe.V2CoreEventDestination.StatusDetails.Disabled? = nil) {
            self.disabled = disabled
        }
    }
}

extension Stripe.V2CoreEventDestination {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonEventbridge
        case azureEventGrid
        case webhookEndpoint
        case other(String)
    }
}

extension Stripe.V2CoreEventDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEndpoint: Hashable, Sendable, JSON.Coded {
        public var signingSecret: String?
        public var url: String?

        public init(signingSecret: String? = nil, url: String? = nil) {
            self.signingSecret = signingSecret
            self.url = url
        }
    }
}
