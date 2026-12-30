public import Coder
import Coder_Macros
public import Form
import Form_ISO_4217
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import ISO_4217
public import Interface
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_1

extension StripeContracts8.Terminal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Readers: Readers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts8.Terminal.Readers.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.List
            func create(
                _ headers: StripeContracts8.Terminal.Readers.Request.CreateHeaders,
                _ request: StripeContracts8.Terminal.Readers.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TerminalReader
            func get(reader: String, _ query: StripeContracts8.Terminal.Readers.Request.GetQuery) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.Get
            func update(
                reader: String,
                _ headers: StripeContracts8.Terminal.Readers.Request.UpdateHeaders,
                _ request: StripeContracts8.Terminal.Readers.Request.Update
            ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.Update
            func delete(reader: String) async throws(Stripe.Failure) -> Stripe.DeletedTerminalReader
            func cancelAction(
                reader: String,
                _ headers: StripeContracts8.Terminal.Readers.Request.CancelActionHeaders,
                _ request: StripeContracts8.Terminal.Readers.Request.CancelAction
            ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.CancelAction
            func collectInputs(
                reader: String,
                _ headers: StripeContracts8.Terminal.Readers.Request.CollectInputsHeaders,
                _ request: StripeContracts8.Terminal.Readers.Request.CollectInputs
            ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.CollectInputs
            func collectPaymentMethod(
                reader: String,
                _ headers: StripeContracts8.Terminal.Readers.Request.CollectPaymentMethodHeaders,
                _ request: StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod
            ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.CollectPaymentMethod
            func confirmPaymentIntent(
                reader: String,
                _ headers: StripeContracts8.Terminal.Readers.Request.ConfirmPaymentIntentHeaders,
                _ request: StripeContracts8.Terminal.Readers.Request.ConfirmPaymentIntent
            ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.ConfirmPaymentIntent
            func processPaymentIntent(
                reader: String,
                _ headers: StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntentHeaders,
                _ request: StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent
            ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.ProcessPaymentIntent
            func processSetupIntent(
                reader: String,
                _ headers: StripeContracts8.Terminal.Readers.Request.ProcessSetupIntentHeaders,
                _ request: StripeContracts8.Terminal.Readers.Request.ProcessSetupIntent
            ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.ProcessSetupIntent
            func refundPayment(
                reader: String,
                _ headers: StripeContracts8.Terminal.Readers.Request.RefundPaymentHeaders,
                _ request: StripeContracts8.Terminal.Readers.Request.RefundPayment
            ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.RefundPayment
            func setReaderDisplay(
                reader: String,
                _ headers: StripeContracts8.Terminal.Readers.Request.SetReaderDisplayHeaders,
                _ request: StripeContracts8.Terminal.Readers.Request.SetReaderDisplay
            ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.Readers.Reply.SetReaderDisplay
        }
    }
}

extension StripeContracts8.Terminal.Readers: HTTP.Interface {}

extension StripeContracts8.Terminal.Readers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/readers"
        HTTP.Query.form(StripeContracts8.Terminal.Readers.Request.ListQuery.self)
    }
}

extension StripeContracts8.Terminal.Readers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/readers"
        HTTP.Header.record(StripeContracts8.Terminal.Readers.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Readers.Request.Create.self)
    }
}

extension StripeContracts8.Terminal.Readers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/readers"
        \.reader
        HTTP.Query.form(StripeContracts8.Terminal.Readers.Request.GetQuery.self)
    }
}

extension StripeContracts8.Terminal.Readers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/readers"
        \.reader
        HTTP.Header.record(StripeContracts8.Terminal.Readers.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Readers.Request.Update.self)
    }
}

extension StripeContracts8.Terminal.Readers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/terminal/readers"
        \.reader
    }
}

extension StripeContracts8.Terminal.Readers.CancelAction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/readers"
        \.reader
        "cancel_action"
        HTTP.Header.record(StripeContracts8.Terminal.Readers.Request.CancelActionHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Readers.Request.CancelAction.self)
    }
}

extension StripeContracts8.Terminal.Readers.CollectInputs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/readers"
        \.reader
        "collect_inputs"
        HTTP.Header.record(StripeContracts8.Terminal.Readers.Request.CollectInputsHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Readers.Request.CollectInputs.self)
    }
}

extension StripeContracts8.Terminal.Readers.CollectPaymentMethod: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/readers"
        \.reader
        "collect_payment_method"
        HTTP.Header.record(StripeContracts8.Terminal.Readers.Request.CollectPaymentMethodHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod.self)
    }
}

extension StripeContracts8.Terminal.Readers.ConfirmPaymentIntent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/readers"
        \.reader
        "confirm_payment_intent"
        HTTP.Header.record(StripeContracts8.Terminal.Readers.Request.ConfirmPaymentIntentHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Readers.Request.ConfirmPaymentIntent.self)
    }
}

extension StripeContracts8.Terminal.Readers.ProcessPaymentIntent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/readers"
        \.reader
        "process_payment_intent"
        HTTP.Header.record(StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntentHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent.self)
    }
}

extension StripeContracts8.Terminal.Readers.ProcessSetupIntent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/readers"
        \.reader
        "process_setup_intent"
        HTTP.Header.record(StripeContracts8.Terminal.Readers.Request.ProcessSetupIntentHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Readers.Request.ProcessSetupIntent.self)
    }
}

extension StripeContracts8.Terminal.Readers.RefundPayment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/readers"
        \.reader
        "refund_payment"
        HTTP.Header.record(StripeContracts8.Terminal.Readers.Request.RefundPaymentHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Readers.Request.RefundPayment.self)
    }
}

extension StripeContracts8.Terminal.Readers.SetReaderDisplay: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/readers"
        \.reader
        "set_reader_display"
        HTTP.Header.record(StripeContracts8.Terminal.Readers.Request.SetReaderDisplayHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.Readers.Request.SetReaderDisplay.self)
    }
}

extension StripeContracts8.Terminal.Readers {
    public enum Request {}
}

extension StripeContracts8.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var deploymentDetails: StripeContracts8.Terminal.Readers.Request.ListQuery.DeploymentDetails?
        public var deviceDeployGroup: String?
        public var deviceType: StripeContracts8.Terminal.Readers.Request.ListQuery.DeviceType?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var location: String?
        public var serialNumber: String?
        public var startingAfter: String?
        public var status: StripeContracts8.Terminal.Readers.Request.ListQuery.Status?

        public init(
            deploymentDetails: StripeContracts8.Terminal.Readers.Request.ListQuery.DeploymentDetails? = nil,
            deviceDeployGroup: String? = nil,
            deviceType: StripeContracts8.Terminal.Readers.Request.ListQuery.DeviceType? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            location: String? = nil,
            serialNumber: String? = nil,
            startingAfter: String? = nil,
            status: StripeContracts8.Terminal.Readers.Request.ListQuery.Status? = nil
        ) {
            self.deploymentDetails = deploymentDetails
            self.deviceDeployGroup = deviceDeployGroup
            self.deviceType = deviceType
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.location = location
            self.serialNumber = serialNumber
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var registrationCode: String
        public var expand: [String]?
        public var label: String?
        public var location: String?
        public var metadata: Stripe.Change<[String: String]>?

        public init(registrationCode: String, expand: [String]? = nil, label: String? = nil, location: String? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.registrationCode = registrationCode
            self.expand = expand
            self.label = label
            self.location = location
            self.metadata = metadata
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var label: Stripe.Change<String>?
        public var metadata: Stripe.Change<[String: String]>?

        public init(expand: [String]? = nil, label: Stripe.Change<String>? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.expand = expand
            self.label = label
            self.metadata = metadata
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    public struct CancelActionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct CancelAction: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    public struct CollectInputsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct CollectInputs: Hashable, Sendable, Form.Coded {
        public var inputs: [StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs]
        public var expand: [String]?
        public var metadata: [String: String]?

        public init(inputs: [StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs], expand: [String]? = nil, metadata: [String: String]? = nil) {
            self.inputs = inputs
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    public struct CollectPaymentMethodHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct CollectPaymentMethod: Hashable, Sendable, Form.Coded {
        public var paymentIntent: String
        public var collectConfig: StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod.CollectConfig?
        public var expand: [String]?

        public init(paymentIntent: String, collectConfig: StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod.CollectConfig? = nil, expand: [String]? = nil) {
            self.paymentIntent = paymentIntent
            self.collectConfig = collectConfig
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    public struct ConfirmPaymentIntentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct ConfirmPaymentIntent: Hashable, Sendable, Form.Coded {
        public var paymentIntent: String
        public var confirmConfig: StripeContracts8.Terminal.Readers.Request.ConfirmPaymentIntent.ConfirmConfig?
        public var expand: [String]?

        public init(paymentIntent: String, confirmConfig: StripeContracts8.Terminal.Readers.Request.ConfirmPaymentIntent.ConfirmConfig? = nil, expand: [String]? = nil) {
            self.paymentIntent = paymentIntent
            self.confirmConfig = confirmConfig
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    public struct ProcessPaymentIntentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct ProcessPaymentIntent: Hashable, Sendable, Form.Coded {
        public var paymentIntent: String
        public var expand: [String]?
        public var processConfig: StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent.ProcessConfig?

        public init(paymentIntent: String, expand: [String]? = nil, processConfig: StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent.ProcessConfig? = nil) {
            self.paymentIntent = paymentIntent
            self.expand = expand
            self.processConfig = processConfig
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    public struct ProcessSetupIntentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct ProcessSetupIntent: Hashable, Sendable, Form.Coded {
        public var allowRedisplay: StripeContracts8.Terminal.Readers.Request.ProcessSetupIntent.AllowRedisplay
        public var setupIntent: String
        public var expand: [String]?
        public var processConfig: StripeContracts8.Terminal.Readers.Request.ProcessSetupIntent.ProcessConfig?

        public init(
            allowRedisplay: StripeContracts8.Terminal.Readers.Request.ProcessSetupIntent.AllowRedisplay,
            setupIntent: String,
            expand: [String]? = nil,
            processConfig: StripeContracts8.Terminal.Readers.Request.ProcessSetupIntent.ProcessConfig? = nil
        ) {
            self.allowRedisplay = allowRedisplay
            self.setupIntent = setupIntent
            self.expand = expand
            self.processConfig = processConfig
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    public struct RefundPaymentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct RefundPayment: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var charge: String?
        public var expand: [String]?
        public var metadata: [String: String]?
        public var paymentIntent: String?
        public var refundApplicationFee: Bool?
        public var refundPaymentConfig: StripeContracts8.Terminal.Readers.Request.RefundPayment.RefundPaymentConfig?
        public var reverseTransfer: Bool?

        public init(
            amount: Int64? = nil,
            charge: String? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            paymentIntent: String? = nil,
            refundApplicationFee: Bool? = nil,
            refundPaymentConfig: StripeContracts8.Terminal.Readers.Request.RefundPayment.RefundPaymentConfig? = nil,
            reverseTransfer: Bool? = nil
        ) {
            self.amount = amount
            self.charge = charge
            self.expand = expand
            self.metadata = metadata
            self.paymentIntent = paymentIntent
            self.refundApplicationFee = refundApplicationFee
            self.refundPaymentConfig = refundPaymentConfig
            self.reverseTransfer = reverseTransfer
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    public struct SetReaderDisplayHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct SetReaderDisplay: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Terminal.Readers.Request.SetReaderDisplay.TypeValue
        public var cart: StripeContracts8.Terminal.Readers.Request.SetReaderDisplay.Cart?
        public var expand: [String]?

        public init(cart: StripeContracts8.Terminal.Readers.Request.SetReaderDisplay.Cart? = nil, expand: [String]? = nil) {
            self.cart = cart
            self.expand = expand
            self.type = .cart
        }

        private init(type: StripeContracts8.Terminal.Readers.Request.SetReaderDisplay.TypeValue, cart: StripeContracts8.Terminal.Readers.Request.SetReaderDisplay.Cart?, expand: [String]?) {
            self.type = type
            self.cart = cart
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.Readers {
    public enum Reply {}
}

extension StripeContracts8.Terminal.Readers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TerminalReader]
        public var hasMore: Bool
        public let object: StripeContracts8.Terminal.Readers.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TerminalReader], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TerminalReader], hasMore: Bool, object: StripeContracts8.Terminal.Readers.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts8.Terminal.Readers.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case terminalReader(Stripe.TerminalReader)
        indirect case deletedTerminalReader(Stripe.DeletedTerminalReader)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Readers.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case terminalReader(Stripe.TerminalReader)
        indirect case deletedTerminalReader(Stripe.DeletedTerminalReader)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Readers.Reply {
    public enum CancelAction: Hashable, Sendable, JSON.Coded {
        indirect case terminalReader(Stripe.TerminalReader)
        indirect case deletedTerminalReader(Stripe.DeletedTerminalReader)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Readers.Reply {
    public enum CollectInputs: Hashable, Sendable, JSON.Coded {
        indirect case terminalReader(Stripe.TerminalReader)
        indirect case deletedTerminalReader(Stripe.DeletedTerminalReader)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Readers.Reply {
    public enum CollectPaymentMethod: Hashable, Sendable, JSON.Coded {
        indirect case terminalReader(Stripe.TerminalReader)
        indirect case deletedTerminalReader(Stripe.DeletedTerminalReader)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Readers.Reply {
    public enum ConfirmPaymentIntent: Hashable, Sendable, JSON.Coded {
        indirect case terminalReader(Stripe.TerminalReader)
        indirect case deletedTerminalReader(Stripe.DeletedTerminalReader)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Readers.Reply {
    public enum ProcessPaymentIntent: Hashable, Sendable, JSON.Coded {
        indirect case terminalReader(Stripe.TerminalReader)
        indirect case deletedTerminalReader(Stripe.DeletedTerminalReader)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Readers.Reply {
    public enum ProcessSetupIntent: Hashable, Sendable, JSON.Coded {
        indirect case terminalReader(Stripe.TerminalReader)
        indirect case deletedTerminalReader(Stripe.DeletedTerminalReader)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Readers.Reply {
    public enum RefundPayment: Hashable, Sendable, JSON.Coded {
        indirect case terminalReader(Stripe.TerminalReader)
        indirect case deletedTerminalReader(Stripe.DeletedTerminalReader)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Readers.Reply {
    public enum SetReaderDisplay: Hashable, Sendable, JSON.Coded {
        indirect case terminalReader(Stripe.TerminalReader)
        indirect case deletedTerminalReader(Stripe.DeletedTerminalReader)
        case other(JSON)
    }
}

extension StripeContracts8.Terminal.Readers.Request.ListQuery.DeploymentDetails.CompletionStatuses {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Readers.Request.ListQuery.DeploymentDetails {
    public enum CompletionStatuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case deferredBatteryInsufficient = "deferred_battery_insufficient"
        case deferredUser = "deferred_user"
        case failedDownload = "failed_download"
        case failedInstall = "failed_install"
        case failedUnknown = "failed_unknown"
        case pending
        case served
        case success
    }
}

extension StripeContracts8.Terminal.Readers.Request.ListQuery.DeviceType {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Readers.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Readers.Request.ListQuery {
    @Form(keys: .snake)
    public struct DeploymentDetails: Hashable, Sendable, Form.Coded {
        public var completionStatuses: [StripeContracts8.Terminal.Readers.Request.ListQuery.DeploymentDetails.CompletionStatuses]

        public init(completionStatuses: [StripeContracts8.Terminal.Readers.Request.ListQuery.DeploymentDetails.CompletionStatuses]) {
            self.completionStatuses = completionStatuses
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.ListQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bbposChipper2x = "bbpos_chipper2x"
        case bbposWisepad3 = "bbpos_wisepad3"
        case bbposWiseposE = "bbpos_wisepos_e"
        case mobilePhoneReader = "mobile_phone_reader"
        case simulatedStripeS700 = "simulated_stripe_s700"
        case simulatedStripeS710 = "simulated_stripe_s710"
        case simulatedStripeT600 = "simulated_stripe_t600"
        case simulatedVerifoneM425 = "simulated_verifone_m425"
        case simulatedVerifoneP630 = "simulated_verifone_p630"
        case simulatedVerifoneUx700 = "simulated_verifone_ux700"
        case simulatedVerifoneV660p = "simulated_verifone_v660p"
        case simulatedWiseposE = "simulated_wisepos_e"
        case stripeM2 = "stripe_m2"
        case stripeS700 = "stripe_s700"
        case stripeS700Devkit = "stripe_s700_devkit"
        case stripeS710 = "stripe_s710"
        case stripeS710Devkit = "stripe_s710_devkit"
        case stripeT600 = "stripe_t600"
        case stripeT600Devkit = "stripe_t600_devkit"
        case verifoneP400 = "verifone_P400"
        case verifoneM425 = "verifone_m425"
        case verifoneP630 = "verifone_p630"
        case verifoneUx700 = "verifone_ux700"
        case verifoneUx700Devkit = "verifone_ux700_devkit"
        case verifoneV660p = "verifone_v660p"
        case verifoneV660pDevkit = "verifone_v660p_devkit"
    }
}

extension StripeContracts8.Terminal.Readers.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offline
        case online
    }
}

extension StripeContracts8.Terminal.Readers.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Readers.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts8.Terminal.Readers.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Readers.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Reply.Get {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.reader") {
                    return .deletedTerminalReader(try Stripe.DeletedTerminalReader.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.reader") { return .terminalReader(try Stripe.TerminalReader.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalReader(let value): try Stripe.TerminalReader.coder.json(value)
                case .deletedTerminalReader(let value): try Stripe.DeletedTerminalReader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts8.Terminal.Readers.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Readers.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Reply.Update {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.reader") {
                    return .deletedTerminalReader(try Stripe.DeletedTerminalReader.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.reader") { return .terminalReader(try Stripe.TerminalReader.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalReader(let value): try Stripe.TerminalReader.coder.json(value)
                case .deletedTerminalReader(let value): try Stripe.DeletedTerminalReader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts8.Terminal.Readers.Request.CancelActionHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Readers.Request.CancelActionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Reply.CancelAction {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.reader") {
                    return .deletedTerminalReader(try Stripe.DeletedTerminalReader.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.reader") { return .terminalReader(try Stripe.TerminalReader.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalReader(let value): try Stripe.TerminalReader.coder.json(value)
                case .deletedTerminalReader(let value): try Stripe.DeletedTerminalReader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts8.Terminal.Readers.Request.CollectInputsHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Readers.Request.CollectInputsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Selection.Choices.Style {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Selection.Choices {
    public enum Style: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case primary
        case secondary
    }
}

extension StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Selection {
    @Form(keys: .snake)
    public struct Choices: Hashable, Sendable, Form.Coded {
        public var id: String
        public var text: String
        public var style: StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Selection.Choices.Style?

        public init(id: String, text: String, style: StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Selection.Choices.Style? = nil) {
            self.id = id
            self.text = text
            self.style = style
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Toggles.DefaultValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Toggles {
    public enum DefaultValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs {
    @Form(keys: .snake)
    public struct CustomText: Hashable, Sendable, Form.Coded {
        public var title: String
        public var description: String?
        public var skipButton: String?
        public var submitButton: String?

        public init(title: String, description: String? = nil, skipButton: String? = nil, submitButton: String? = nil) {
            self.title = title
            self.description = description
            self.skipButton = skipButton
            self.submitButton = submitButton
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs {
    @Form(keys: .snake)
    public struct Selection: Hashable, Sendable, Form.Coded {
        public var choices: [StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Selection.Choices]

        public init(choices: [StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Selection.Choices]) {
            self.choices = choices
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs {
    @Form(keys: .snake)
    public struct Toggles: Hashable, Sendable, Form.Coded {
        public var defaultValue: StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Toggles.DefaultValue?
        public var description: String?
        public var title: String?

        public init(defaultValue: StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Toggles.DefaultValue? = nil, description: String? = nil, title: String? = nil) {
            self.defaultValue = defaultValue
            self.description = description
            self.title = title
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case email
        case numeric
        case phone
        case selection
        case signature
        case text
    }
}

extension StripeContracts8.Terminal.Readers.Request.CollectInputs {
    @Form(keys: .snake)
    public struct Inputs: Hashable, Sendable, Form.Coded {
        public var customText: StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.CustomText
        public var type: StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.TypeValue
        public var required: Bool?
        public var selection: StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Selection?
        public var toggles: [StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Toggles]?

        public init(
            customText: StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.CustomText,
            type: StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.TypeValue,
            required: Bool? = nil,
            selection: StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Selection? = nil,
            toggles: [StripeContracts8.Terminal.Readers.Request.CollectInputs.Inputs.Toggles]? = nil
        ) {
            self.customText = customText
            self.type = type
            self.required = required
            self.selection = selection
            self.toggles = toggles
        }
    }
}

extension StripeContracts8.Terminal.Readers.Reply.CollectInputs {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.reader") {
                    return .deletedTerminalReader(try Stripe.DeletedTerminalReader.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.reader") { return .terminalReader(try Stripe.TerminalReader.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalReader(let value): try Stripe.TerminalReader.coder.json(value)
                case .deletedTerminalReader(let value): try Stripe.DeletedTerminalReader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts8.Terminal.Readers.Request.CollectPaymentMethodHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Readers.Request.CollectPaymentMethodHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod.CollectConfig.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod.CollectConfig {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod.CollectConfig {
    @Form(keys: .snake)
    public struct Tipping: Hashable, Sendable, Form.Coded {
        public var amountEligible: Int64?

        public init(amountEligible: Int64? = nil) {
            self.amountEligible = amountEligible
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod {
    @Form(keys: .snake)
    public struct CollectConfig: Hashable, Sendable, Form.Coded {
        public var allowRedisplay: StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod.CollectConfig.AllowRedisplay?
        public var enableCustomerCancellation: Bool?
        public var skipTipping: Bool?
        public var tipping: StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod.CollectConfig.Tipping?

        public init(
            allowRedisplay: StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod.CollectConfig.AllowRedisplay? = nil,
            enableCustomerCancellation: Bool? = nil,
            skipTipping: Bool? = nil,
            tipping: StripeContracts8.Terminal.Readers.Request.CollectPaymentMethod.CollectConfig.Tipping? = nil
        ) {
            self.allowRedisplay = allowRedisplay
            self.enableCustomerCancellation = enableCustomerCancellation
            self.skipTipping = skipTipping
            self.tipping = tipping
        }
    }
}

extension StripeContracts8.Terminal.Readers.Reply.CollectPaymentMethod {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.reader") {
                    return .deletedTerminalReader(try Stripe.DeletedTerminalReader.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.reader") { return .terminalReader(try Stripe.TerminalReader.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalReader(let value): try Stripe.TerminalReader.coder.json(value)
                case .deletedTerminalReader(let value): try Stripe.DeletedTerminalReader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts8.Terminal.Readers.Request.ConfirmPaymentIntentHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Readers.Request.ConfirmPaymentIntentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.ConfirmPaymentIntent {
    @Form(keys: .snake)
    public struct ConfirmConfig: Hashable, Sendable, Form.Coded {
        public var returnUrl: String?

        public init(returnUrl: String? = nil) {
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts8.Terminal.Readers.Reply.ConfirmPaymentIntent {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.reader") {
                    return .deletedTerminalReader(try Stripe.DeletedTerminalReader.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.reader") { return .terminalReader(try Stripe.TerminalReader.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalReader(let value): try Stripe.TerminalReader.coder.json(value)
                case .deletedTerminalReader(let value): try Stripe.DeletedTerminalReader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntentHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent.ProcessConfig.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent.ProcessConfig {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent.ProcessConfig {
    @Form(keys: .snake)
    public struct Tipping: Hashable, Sendable, Form.Coded {
        public var amountEligible: Int64?

        public init(amountEligible: Int64? = nil) {
            self.amountEligible = amountEligible
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent {
    @Form(keys: .snake)
    public struct ProcessConfig: Hashable, Sendable, Form.Coded {
        public var allowRedisplay: StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent.ProcessConfig.AllowRedisplay?
        public var enableCustomerCancellation: Bool?
        public var returnUrl: String?
        public var skipTipping: Bool?
        public var tipping: StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent.ProcessConfig.Tipping?

        public init(
            allowRedisplay: StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent.ProcessConfig.AllowRedisplay? = nil,
            enableCustomerCancellation: Bool? = nil,
            returnUrl: String? = nil,
            skipTipping: Bool? = nil,
            tipping: StripeContracts8.Terminal.Readers.Request.ProcessPaymentIntent.ProcessConfig.Tipping? = nil
        ) {
            self.allowRedisplay = allowRedisplay
            self.enableCustomerCancellation = enableCustomerCancellation
            self.returnUrl = returnUrl
            self.skipTipping = skipTipping
            self.tipping = tipping
        }
    }
}

extension StripeContracts8.Terminal.Readers.Reply.ProcessPaymentIntent {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.reader") {
                    return .deletedTerminalReader(try Stripe.DeletedTerminalReader.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.reader") { return .terminalReader(try Stripe.TerminalReader.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalReader(let value): try Stripe.TerminalReader.coder.json(value)
                case .deletedTerminalReader(let value): try Stripe.DeletedTerminalReader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts8.Terminal.Readers.Request.ProcessSetupIntentHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Readers.Request.ProcessSetupIntentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.ProcessSetupIntent.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Readers.Request.ProcessSetupIntent {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts8.Terminal.Readers.Request.ProcessSetupIntent {
    @Form(keys: .snake)
    public struct ProcessConfig: Hashable, Sendable, Form.Coded {
        public var enableCustomerCancellation: Bool?

        public init(enableCustomerCancellation: Bool? = nil) {
            self.enableCustomerCancellation = enableCustomerCancellation
        }
    }
}

extension StripeContracts8.Terminal.Readers.Reply.ProcessSetupIntent {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.reader") {
                    return .deletedTerminalReader(try Stripe.DeletedTerminalReader.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.reader") { return .terminalReader(try Stripe.TerminalReader.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalReader(let value): try Stripe.TerminalReader.coder.json(value)
                case .deletedTerminalReader(let value): try Stripe.DeletedTerminalReader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts8.Terminal.Readers.Request.RefundPaymentHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Readers.Request.RefundPaymentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.RefundPayment {
    @Form(keys: .snake)
    public struct RefundPaymentConfig: Hashable, Sendable, Form.Coded {
        public var enableCustomerCancellation: Bool?

        public init(enableCustomerCancellation: Bool? = nil) {
            self.enableCustomerCancellation = enableCustomerCancellation
        }
    }
}

extension StripeContracts8.Terminal.Readers.Reply.RefundPayment {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.reader") {
                    return .deletedTerminalReader(try Stripe.DeletedTerminalReader.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.reader") { return .terminalReader(try Stripe.TerminalReader.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalReader(let value): try Stripe.TerminalReader.coder.json(value)
                case .deletedTerminalReader(let value): try Stripe.DeletedTerminalReader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts8.Terminal.Readers.Request.SetReaderDisplayHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.Readers.Request.SetReaderDisplayHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.SetReaderDisplay.Cart {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var description: String
        public var quantity: Int64

        public init(amount: Int64, description: String, quantity: Int64) {
            self.amount = amount
            self.description = description
            self.quantity = quantity
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.SetReaderDisplay.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.Readers.Request.SetReaderDisplay {
    @Form(keys: .snake)
    public struct Cart: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var lineItems: [StripeContracts8.Terminal.Readers.Request.SetReaderDisplay.Cart.LineItems]
        public var total: Int64
        public var tax: Int64?

        public init(currency: Coder::Coder.Text<ISO.`4217`.Code>, lineItems: [StripeContracts8.Terminal.Readers.Request.SetReaderDisplay.Cart.LineItems], total: Int64, tax: Int64? = nil) {
            self.currency = currency
            self.lineItems = lineItems
            self.total = total
            self.tax = tax
        }
    }
}

extension StripeContracts8.Terminal.Readers.Request.SetReaderDisplay {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cart
    }
}

extension StripeContracts8.Terminal.Readers.Reply.SetReaderDisplay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.reader") {
                    return .deletedTerminalReader(try Stripe.DeletedTerminalReader.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.reader") { return .terminalReader(try Stripe.TerminalReader.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalReader(let value): try Stripe.TerminalReader.coder.json(value)
                case .deletedTerminalReader(let value): try Stripe.DeletedTerminalReader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
