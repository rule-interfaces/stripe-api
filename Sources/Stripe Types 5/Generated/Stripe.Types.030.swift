public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementOutboundSetupIntent: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2MoneyManagementOutboundSetupIntent.Object
        public var status: Stripe.V2MoneyManagementOutboundSetupIntent.Status
        public var usageIntent: Stripe.V2MoneyManagementOutboundSetupIntent.UsageIntent
        public var payoutMethod: Stripe.V2MoneyManagementPayoutMethod?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            status: Stripe.V2MoneyManagementOutboundSetupIntent.Status,
            usageIntent: Stripe.V2MoneyManagementOutboundSetupIntent.UsageIntent,
            payoutMethod: Stripe.V2MoneyManagementPayoutMethod? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.status = status
            self.usageIntent = usageIntent
            self.payoutMethod = payoutMethod
            self.object = .v2MoneyManagementOutboundSetupIntent
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            object: Stripe.V2MoneyManagementOutboundSetupIntent.Object,
            status: Stripe.V2MoneyManagementOutboundSetupIntent.Status,
            usageIntent: Stripe.V2MoneyManagementOutboundSetupIntent.UsageIntent,
            payoutMethod: Stripe.V2MoneyManagementPayoutMethod?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.usageIntent = usageIntent
            self.payoutMethod = payoutMethod
        }
    }
}

extension Stripe.V2MoneyManagementOutboundSetupIntent.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementOutboundSetupIntent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "requires_action": .requiresAction
            case "requires_payout_method": .requiresPayoutMethod
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .requiresAction: "requires_action"
        case .requiresPayoutMethod: "requires_payout_method"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementOutboundSetupIntent.UsageIntent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payment": .payment
            case "transfer": .transfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payment: "payment"
        case .transfer: "transfer"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementOutboundSetupIntent {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementOutboundSetupIntent = "v2.money_management.outbound_setup_intent"
    }
}

extension Stripe.V2MoneyManagementOutboundSetupIntent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case requiresAction
        case requiresPayoutMethod
        case succeeded
        case other(String)
    }
}

extension Stripe.V2MoneyManagementOutboundSetupIntent {
    public enum UsageIntent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payment
        case transfer
        case other(String)
    }
}
