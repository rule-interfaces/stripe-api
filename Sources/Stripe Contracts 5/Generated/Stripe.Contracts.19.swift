public import Coder
import Coder_Macros
public import Form
import Form_ISO_4217
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import ISO_4217
public import Stripe_Types

extension StripeContracts5.PaymentIntents {
    public enum Request {}
}

extension StripeContracts5.PaymentIntents.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts5.PaymentIntents.Request.ListQuery.Created?
        public var customer: String?
        public var customerAccount: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(
            created: StripeContracts5.PaymentIntents.Request.ListQuery.Created? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.created = created
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var allowedPaymentMethodTypes: [StripeContracts5.PaymentIntents.Request.Create.AllowedPaymentMethodTypes]?
        public var amountDetails: StripeContracts5.PaymentIntents.Request.Create.AmountDetails?
        public var applicationFeeAmount: Int64?
        public var automaticPaymentMethods: StripeContracts5.PaymentIntents.Request.Create.AutomaticPaymentMethods?
        public var captureMethod: StripeContracts5.PaymentIntents.Request.Create.CaptureMethod?
        public var confirm: Bool?
        public var confirmationMethod: StripeContracts5.PaymentIntents.Request.Create.ConfirmationMethod?
        public var confirmationToken: String?
        public var customer: String?
        public var customerAccount: String?
        public var description: String?
        public var errorOnRequiresAction: Bool?
        public var excludedPaymentMethodTypes: [StripeContracts5.PaymentIntents.Request.Create.ExcludedPaymentMethodTypes]?
        public var expand: [String]?
        public var hooks: StripeContracts5.PaymentIntents.Request.Create.Hooks?
        public var mandate: String?
        public var mandateData: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.MandateData>?
        public var metadata: [String: String]?
        public var offSession: StripeContracts5.PaymentIntents.Request.Create.OffSession?
        public var onBehalfOf: String?
        public var paymentDetails: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails?
        public var paymentMethod: String?
        public var paymentMethodConfiguration: String?
        public var paymentMethodData: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData?
        public var paymentMethodOptions: Stripe.Looped<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions>?
        public var radarOptions: StripeContracts5.PaymentIntents.Request.Create.RadarOptions?
        public var receiptEmail: String?
        public var returnUrl: String?
        public var setupFutureUsage: StripeContracts5.PaymentIntents.Request.Create.SetupFutureUsage?
        public var shipping: StripeContracts5.PaymentIntents.Request.Create.Shipping?
        public var statementDescriptor: String?
        public var statementDescriptorSuffix: String?
        public var transferData: StripeContracts5.PaymentIntents.Request.Create.TransferData?
        public var transferGroup: String?
        public var useStripeSdk: Bool?

        @inline(never)
        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            allowedPaymentMethodTypes: [StripeContracts5.PaymentIntents.Request.Create.AllowedPaymentMethodTypes]? = nil,
            amountDetails: StripeContracts5.PaymentIntents.Request.Create.AmountDetails? = nil,
            applicationFeeAmount: Int64? = nil,
            automaticPaymentMethods: StripeContracts5.PaymentIntents.Request.Create.AutomaticPaymentMethods? = nil,
            captureMethod: StripeContracts5.PaymentIntents.Request.Create.CaptureMethod? = nil,
            confirm: Bool? = nil,
            confirmationMethod: StripeContracts5.PaymentIntents.Request.Create.ConfirmationMethod? = nil,
            confirmationToken: String? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            errorOnRequiresAction: Bool? = nil,
            excludedPaymentMethodTypes: [StripeContracts5.PaymentIntents.Request.Create.ExcludedPaymentMethodTypes]? = nil,
            expand: [String]? = nil,
            hooks: StripeContracts5.PaymentIntents.Request.Create.Hooks? = nil,
            mandate: String? = nil,
            mandateData: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.MandateData>? = nil,
            metadata: [String: String]? = nil,
            offSession: StripeContracts5.PaymentIntents.Request.Create.OffSession? = nil,
            onBehalfOf: String? = nil,
            paymentDetails: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails? = nil,
            paymentMethod: String? = nil,
            paymentMethodConfiguration: String? = nil,
            paymentMethodData: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData? = nil,
            paymentMethodOptions: Stripe.Looped<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions>? = nil,
            radarOptions: StripeContracts5.PaymentIntents.Request.Create.RadarOptions? = nil,
            receiptEmail: String? = nil,
            returnUrl: String? = nil,
            setupFutureUsage: StripeContracts5.PaymentIntents.Request.Create.SetupFutureUsage? = nil,
            shipping: StripeContracts5.PaymentIntents.Request.Create.Shipping? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferData: StripeContracts5.PaymentIntents.Request.Create.TransferData? = nil,
            transferGroup: String? = nil,
            useStripeSdk: Bool? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.amountDetails = amountDetails
            self.applicationFeeAmount = applicationFeeAmount
            self.automaticPaymentMethods = automaticPaymentMethods
            self.captureMethod = captureMethod
            self.confirm = confirm
            self.confirmationMethod = confirmationMethod
            self.confirmationToken = confirmationToken
            self.customer = customer
            self.customerAccount = customerAccount
            self.description = description
            self.errorOnRequiresAction = errorOnRequiresAction
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.expand = expand
            self.hooks = hooks
            self.mandate = mandate
            self.mandateData = mandateData
            self.metadata = metadata
            self.offSession = offSession
            self.onBehalfOf = onBehalfOf
            self.paymentDetails = paymentDetails
            self.paymentMethod = paymentMethod
            self.paymentMethodConfiguration = paymentMethodConfiguration
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
            self.radarOptions = radarOptions
            self.receiptEmail = receiptEmail
            self.returnUrl = returnUrl
            self.setupFutureUsage = setupFutureUsage
            self.shipping = shipping
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferData = transferData
            self.transferGroup = transferGroup
            self.useStripeSdk = useStripeSdk
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var clientSecret: String?
        public var expand: [String]?

        public init(clientSecret: String? = nil, expand: [String]? = nil) {
            self.clientSecret = clientSecret
            self.expand = expand
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var allowedPaymentMethodTypes: [StripeContracts5.PaymentIntents.Request.Update.AllowedPaymentMethodTypes]?
        public var amount: Int64?
        public var amountDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.AmountDetails>?
        public var applicationFeeAmount: Stripe.Change<Int64>?
        public var captureMethod: StripeContracts5.PaymentIntents.Request.Update.CaptureMethod?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customer: String?
        public var customerAccount: String?
        public var description: String?
        public var excludedPaymentMethodTypes: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Update.ExcludedPaymentMethodTypes]>?
        public var expand: [String]?
        public var hooks: StripeContracts5.PaymentIntents.Request.Update.Hooks?
        public var metadata: Stripe.Change<[String: String]>?
        public var paymentDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentDetails>?
        public var paymentMethod: String?
        public var paymentMethodConfiguration: String?
        public var paymentMethodData: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData?
        public var paymentMethodOptions: Stripe.Looped<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions>?
        public var receiptEmail: Stripe.Change<String>?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.SetupFutureUsage>?
        public var shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.Shipping>?
        public var statementDescriptor: String?
        public var statementDescriptorSuffix: String?
        public var transferData: StripeContracts5.PaymentIntents.Request.Update.TransferData?
        public var transferGroup: String?

        @inline(never)
        public init(
            allowedPaymentMethodTypes: [StripeContracts5.PaymentIntents.Request.Update.AllowedPaymentMethodTypes]? = nil,
            amount: Int64? = nil,
            amountDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.AmountDetails>? = nil,
            applicationFeeAmount: Stripe.Change<Int64>? = nil,
            captureMethod: StripeContracts5.PaymentIntents.Request.Update.CaptureMethod? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            excludedPaymentMethodTypes: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Update.ExcludedPaymentMethodTypes]>? = nil,
            expand: [String]? = nil,
            hooks: StripeContracts5.PaymentIntents.Request.Update.Hooks? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            paymentDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentDetails>? = nil,
            paymentMethod: String? = nil,
            paymentMethodConfiguration: String? = nil,
            paymentMethodData: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData? = nil,
            paymentMethodOptions: Stripe.Looped<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions>? = nil,
            receiptEmail: Stripe.Change<String>? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.SetupFutureUsage>? = nil,
            shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.Shipping>? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferData: StripeContracts5.PaymentIntents.Request.Update.TransferData? = nil,
            transferGroup: String? = nil
        ) {
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.amount = amount
            self.amountDetails = amountDetails
            self.applicationFeeAmount = applicationFeeAmount
            self.captureMethod = captureMethod
            self.currency = currency
            self.customer = customer
            self.customerAccount = customerAccount
            self.description = description
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.expand = expand
            self.hooks = hooks
            self.metadata = metadata
            self.paymentDetails = paymentDetails
            self.paymentMethod = paymentMethod
            self.paymentMethodConfiguration = paymentMethodConfiguration
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
            self.receiptEmail = receiptEmail
            self.setupFutureUsage = setupFutureUsage
            self.shipping = shipping
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferData = transferData
            self.transferGroup = transferGroup
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    public struct ApplyCustomerBalanceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    @Form(keys: .snake)
    public struct ApplyCustomerBalance: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var expand: [String]?

        public init(amount: Int64? = nil, currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil, expand: [String]? = nil) {
            self.amount = amount
            self.currency = currency
            self.expand = expand
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var cancellationReason: StripeContracts5.PaymentIntents.Request.Cancel.CancellationReason?
        public var expand: [String]?

        public init(cancellationReason: StripeContracts5.PaymentIntents.Request.Cancel.CancellationReason? = nil, expand: [String]? = nil) {
            self.cancellationReason = cancellationReason
            self.expand = expand
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    public struct CaptureHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    @Form(keys: .snake)
    public struct Capture: Hashable, Sendable, Form.Coded {
        public var amountDetails: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails?
        public var amountToCapture: Int64?
        public var applicationFeeAmount: Int64?
        public var expand: [String]?
        public var finalCapture: Bool?
        public var hooks: StripeContracts5.PaymentIntents.Request.Capture.Hooks?
        public var metadata: Stripe.Change<[String: String]>?
        public var paymentDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails>?
        public var statementDescriptor: String?
        public var statementDescriptorSuffix: String?
        public var transferData: StripeContracts5.PaymentIntents.Request.Capture.TransferData?

        public init(
            amountDetails: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails? = nil,
            amountToCapture: Int64? = nil,
            applicationFeeAmount: Int64? = nil,
            expand: [String]? = nil,
            finalCapture: Bool? = nil,
            hooks: StripeContracts5.PaymentIntents.Request.Capture.Hooks? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            paymentDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails>? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferData: StripeContracts5.PaymentIntents.Request.Capture.TransferData? = nil
        ) {
            self.amountDetails = amountDetails
            self.amountToCapture = amountToCapture
            self.applicationFeeAmount = applicationFeeAmount
            self.expand = expand
            self.finalCapture = finalCapture
            self.hooks = hooks
            self.metadata = metadata
            self.paymentDetails = paymentDetails
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferData = transferData
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    public struct ConfirmHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    @Form(keys: .snake)
    public struct Confirm: Hashable, Sendable, Form.Coded {
        public var allowedPaymentMethodTypes: [StripeContracts5.PaymentIntents.Request.Confirm.AllowedPaymentMethodTypes]?
        public var amountDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails>?
        public var amountToConfirm: Int64?
        public var captureMethod: StripeContracts5.PaymentIntents.Request.Confirm.CaptureMethod?
        public var clientSecret: String?
        public var confirmationToken: String?
        public var errorOnRequiresAction: Bool?
        public var excludedPaymentMethodTypes: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Confirm.ExcludedPaymentMethodTypes]>?
        public var expand: [String]?
        public var hooks: StripeContracts5.PaymentIntents.Request.Confirm.Hooks?
        public var mandate: String?
        public var mandateData: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.MandateData>?
        public var offSession: StripeContracts5.PaymentIntents.Request.Confirm.OffSession?
        public var paymentDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails>?
        public var paymentMethod: String?
        public var paymentMethodData: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData?
        public var paymentMethodOptions: Stripe.Looped<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions>?
        public var radarOptions: StripeContracts5.PaymentIntents.Request.Confirm.RadarOptions?
        public var receiptEmail: Stripe.Change<String>?
        public var returnUrl: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.SetupFutureUsage>?
        public var shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.Shipping>?
        public var useStripeSdk: Bool?

        @inline(never)
        public init(
            allowedPaymentMethodTypes: [StripeContracts5.PaymentIntents.Request.Confirm.AllowedPaymentMethodTypes]? = nil,
            amountDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails>? = nil,
            amountToConfirm: Int64? = nil,
            captureMethod: StripeContracts5.PaymentIntents.Request.Confirm.CaptureMethod? = nil,
            clientSecret: String? = nil,
            confirmationToken: String? = nil,
            errorOnRequiresAction: Bool? = nil,
            excludedPaymentMethodTypes: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Confirm.ExcludedPaymentMethodTypes]>? = nil,
            expand: [String]? = nil,
            hooks: StripeContracts5.PaymentIntents.Request.Confirm.Hooks? = nil,
            mandate: String? = nil,
            mandateData: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.MandateData>? = nil,
            offSession: StripeContracts5.PaymentIntents.Request.Confirm.OffSession? = nil,
            paymentDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails>? = nil,
            paymentMethod: String? = nil,
            paymentMethodData: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData? = nil,
            paymentMethodOptions: Stripe.Looped<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions>? = nil,
            radarOptions: StripeContracts5.PaymentIntents.Request.Confirm.RadarOptions? = nil,
            receiptEmail: Stripe.Change<String>? = nil,
            returnUrl: String? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.SetupFutureUsage>? = nil,
            shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.Shipping>? = nil,
            useStripeSdk: Bool? = nil
        ) {
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.amountDetails = amountDetails
            self.amountToConfirm = amountToConfirm
            self.captureMethod = captureMethod
            self.clientSecret = clientSecret
            self.confirmationToken = confirmationToken
            self.errorOnRequiresAction = errorOnRequiresAction
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.expand = expand
            self.hooks = hooks
            self.mandate = mandate
            self.mandateData = mandateData
            self.offSession = offSession
            self.paymentDetails = paymentDetails
            self.paymentMethod = paymentMethod
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
            self.radarOptions = radarOptions
            self.receiptEmail = receiptEmail
            self.returnUrl = returnUrl
            self.setupFutureUsage = setupFutureUsage
            self.shipping = shipping
            self.useStripeSdk = useStripeSdk
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    public struct IncrementAuthorizationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    @Form(keys: .snake)
    public struct IncrementAuthorization: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var amountDetails: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails?
        public var applicationFeeAmount: Int64?
        public var description: String?
        public var expand: [String]?
        public var hooks: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.Hooks?
        public var metadata: [String: String]?
        public var paymentDetails: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.PaymentDetails?
        public var statementDescriptor: String?
        public var transferData: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.TransferData?

        public init(
            amount: Int64,
            amountDetails: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails? = nil,
            applicationFeeAmount: Int64? = nil,
            description: String? = nil,
            expand: [String]? = nil,
            hooks: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.Hooks? = nil,
            metadata: [String: String]? = nil,
            paymentDetails: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.PaymentDetails? = nil,
            statementDescriptor: String? = nil,
            transferData: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.TransferData? = nil
        ) {
            self.amount = amount
            self.amountDetails = amountDetails
            self.applicationFeeAmount = applicationFeeAmount
            self.description = description
            self.expand = expand
            self.hooks = hooks
            self.metadata = metadata
            self.paymentDetails = paymentDetails
            self.statementDescriptor = statementDescriptor
            self.transferData = transferData
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    public struct VerifyMicrodepositsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request {
    @Form(keys: .snake)
    public struct VerifyMicrodeposits: Hashable, Sendable, Form.Coded {
        public var amounts: [Int64]?
        public var clientSecret: String?
        public var descriptorCode: String?
        public var expand: [String]?

        public init(amounts: [Int64]? = nil, clientSecret: String? = nil, descriptorCode: String? = nil, expand: [String]? = nil) {
            self.amounts = amounts
            self.clientSecret = clientSecret
            self.descriptorCode = descriptorCode
            self.expand = expand
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts5.PaymentIntents.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts5.PaymentIntents.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts5.PaymentIntents.Request.ListQuery.Created {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts5.PaymentIntents.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts5.PaymentIntents.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.PaymentIntents.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.AllowedPaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions.Paypal {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case digitalGoods = "digital_goods"
        case donation
        case physicalGoods = "physical_goods"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var commodityCode: String?

        public init(commodityCode: String? = nil) {
            self.commodityCode = commodityCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CardPresent: Hashable, Sendable, Form.Coded {
        public var commodityCode: String?

        public init(commodityCode: String? = nil) {
            self.commodityCode = commodityCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var imageUrl: String?
        public var productUrl: String?
        public var reference: String?
        public var subscriptionReference: String?

        public init(imageUrl: String? = nil, productUrl: String? = nil, reference: String? = nil, subscriptionReference: String? = nil) {
            self.imageUrl = imageUrl
            self.productUrl = productUrl
            self.reference = reference
            self.subscriptionReference = subscriptionReference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var category: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category?
        public var description: String?
        public var soldBy: String?

        public init(category: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category? = nil, description: String? = nil, soldBy: String? = nil) {
            self.category = category
            self.description = description
            self.soldBy = soldBy
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var card: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions.Card?
        public var cardPresent: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions.CardPresent?
        public var klarna: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions.Klarna?
        public var paypal: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions.Paypal?

        public init(
            card: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions.Card? = nil,
            cardPresent: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions.CardPresent? = nil,
            klarna: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions.Klarna? = nil,
            paypal: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions.Paypal? = nil
        ) {
            self.card = card
            self.cardPresent = cardPresent
            self.klarna = klarna
            self.paypal = paypal
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var totalTaxAmount: Int64

        public init(totalTaxAmount: Int64) {
            self.totalTaxAmount = totalTaxAmount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.AmountDetails {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var productName: String
        public var quantity: Int64
        public var unitCost: Int64
        public var discountAmount: Int64?
        public var paymentMethodOptions: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions?
        public var productCode: String?
        public var tax: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.Tax?
        public var unitOfMeasure: String?

        public init(
            productName: String,
            quantity: Int64,
            unitCost: Int64,
            discountAmount: Int64? = nil,
            paymentMethodOptions: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.PaymentMethodOptions? = nil,
            productCode: String? = nil,
            tax: StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems.Tax? = nil,
            unitOfMeasure: String? = nil
        ) {
            self.productName = productName
            self.quantity = quantity
            self.unitCost = unitCost
            self.discountAmount = discountAmount
            self.paymentMethodOptions = paymentMethodOptions
            self.productCode = productCode
            self.tax = tax
            self.unitOfMeasure = unitOfMeasure
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.AmountDetails {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var amount: Stripe.Change<Int64>?
        public var fromPostalCode: Stripe.Change<String>?
        public var toPostalCode: Stripe.Change<String>?

        public init(amount: Stripe.Change<Int64>? = nil, fromPostalCode: Stripe.Change<String>? = nil, toPostalCode: Stripe.Change<String>? = nil) {
            self.amount = amount
            self.fromPostalCode = fromPostalCode
            self.toPostalCode = toPostalCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.AmountDetails {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var totalTaxAmount: Int64

        public init(totalTaxAmount: Int64) {
            self.totalTaxAmount = totalTaxAmount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.AutomaticPaymentMethods.AllowRedirects {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.AutomaticPaymentMethods {
    public enum AllowRedirects: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.CaptureMethod {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.ConfirmationMethod {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.ExcludedPaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.Hooks.Inputs {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var calculation: Stripe.Change<String>

        public init(calculation: Stripe.Change<String>) {
            self.calculation = calculation
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.Hooks {
    @Form(keys: .snake)
    public struct Inputs: Hashable, Sendable, Form.Coded {
        public var tax: StripeContracts5.PaymentIntents.Request.Create.Hooks.Inputs.Tax?

        public init(tax: StripeContracts5.PaymentIntents.Request.Create.Hooks.Inputs.Tax? = nil) {
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.MandateData.CustomerAcceptance.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.MandateData.CustomerAcceptance {
    @Form(keys: .snake)
    public struct Online: Hashable, Sendable, Form.Coded {
        public var ipAddress: String
        public var userAgent: String

        public init(ipAddress: String, userAgent: String) {
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.MandateData.CustomerAcceptance {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offline
        case online
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.MandateData {
    @Form(keys: .snake)
    public struct CustomerAcceptance: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts5.PaymentIntents.Request.Create.MandateData.CustomerAcceptance.TypeValue
        public var acceptedAt: Int64?
        public var offline: [String: String]?
        public var online: StripeContracts5.PaymentIntents.Request.Create.MandateData.CustomerAcceptance.Online?

        public init(
            type: StripeContracts5.PaymentIntents.Request.Create.MandateData.CustomerAcceptance.TypeValue,
            acceptedAt: Int64? = nil,
            offline: [String: String]? = nil,
            online: StripeContracts5.PaymentIntents.Request.Create.MandateData.CustomerAcceptance.Online? = nil
        ) {
            self.type = type
            self.acceptedAt = acceptedAt
            self.offline = offline
            self.online = online
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.OffSession.Choice {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.OffSession {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(Bool.fields, node) { return .flag(value) }
                if let value = Stripe.read(StripeContracts5.PaymentIntents.Request.Create.OffSession.Choice.fields, node) { return .choice(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .choice(let value): try StripeContracts5.PaymentIntents.Request.Create.OffSession.Choice.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.OffSession {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneOff = "one_off"
        case recurring
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Distance.Unit {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Distance {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case kilometers
        case miles
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Drivers {
    @Form(keys: .snake)
    public struct DateOfBirth: Hashable, Sendable, Form.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.DropOff {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Insurances.InsuranceType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Insurances {
    public enum InsuranceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case liabilitySupplement = "liability_supplement"
        case lossDamageWaiver = "loss_damage_waiver"
        case other
        case partialDamageWaiver = "partial_damage_waiver"
        case personalAccident = "personal_accident"
        case personalEffects = "personal_effects"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Pickup {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.ExtraCharges.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.ExtraCharges {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case extraMileage = "extra_mileage"
        case gas
        case gps
        case lateCharge = "late_charge"
        case oneWayDropOff = "one_way_drop_off"
        case other
        case parking
        case phone
        case regularMileage = "regular_mileage"
        case towing
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.RateUnit {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.Tax {
    @Form(keys: .snake)
    public struct TaxItems: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var rate: Int64?
        public var type: String?

        public init(amount: Int64? = nil, rate: Int64? = nil, type: String? = nil) {
            self.amount = amount
            self.rate = rate
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var corporateClientCode: String?
        public var coupon: String?
        public var maximumFreeMilesOrKilometers: Int64?

        public init(corporateClientCode: String? = nil, coupon: String? = nil, maximumFreeMilesOrKilometers: Int64? = nil) {
            self.corporateClientCode = corporateClientCode
            self.coupon = coupon
            self.maximumFreeMilesOrKilometers = maximumFreeMilesOrKilometers
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total {
    @Form(keys: .snake)
    public struct ExtraCharges: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var type: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.ExtraCharges.TypeValue

        public init(amount: Int64, type: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.ExtraCharges.TypeValue) {
            self.amount = amount
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total {
    public enum RateUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case days
        case kilometers
        case miles
        case months
        case weeks
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var taxExemptIndicator: Bool?
        public var taxItems: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.Tax.TaxItems]?

        public init(taxExemptIndicator: Bool? = nil, taxItems: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.Tax.TaxItems]? = nil) {
            self.taxExemptIndicator = taxExemptIndicator
            self.taxItems = taxItems
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Vehicle.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Vehicle.VehicleClass {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Vehicle {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cargoVan = "cargo_van"
        case compact
        case economy
        case exotic
        case exoticSuv = "exotic_suv"
        case fifteenPassengerVan = "fifteen_passenger_van"
        case fourWheelDrive = "four_wheel_drive"
        case fullSize = "full_size"
        case intermediate
        case largeSuv = "large_suv"
        case largeTruck = "large_truck"
        case luxury
        case mediumSuv = "medium_suv"
        case midsize
        case mini
        case minivan
        case miscellaneous
        case moped
        case movingVan = "moving_van"
        case premium
        case regular
        case smallMediumTruck = "small_medium_truck"
        case smallSuv = "small_suv"
        case special
        case standard
        case stretch
        case subcompact
        case taxi
        case twelveFootTruck = "twelve_foot_truck"
        case twelvePassengerVan = "twelve_passenger_van"
        case twentyFootTruck = "twenty_foot_truck"
        case twentyFourFootTruck = "twenty_four_foot_truck"
        case twentySixFootTruck = "twenty_six_foot_truck"
        case unique
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Vehicle {
    public enum VehicleClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case economy
        case firstClass = "first_class"
        case premiumEconomy = "premium_economy"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Affiliate: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var name: String?

        public init(code: String? = nil, name: String? = nil) {
            self.code = code
            self.name = name
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Distance: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var unit: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Distance.Unit

        public init(amount: Int64, unit: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Distance.Unit) {
            self.amount = amount
            self.unit = unit
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Drivers: Hashable, Sendable, Form.Coded {
        public var name: String
        public var dateOfBirth: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Drivers.DateOfBirth?
        public var driverIdentificationNumber: String?
        public var driverTaxNumber: String?

        public init(
            name: String,
            dateOfBirth: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Drivers.DateOfBirth? = nil,
            driverIdentificationNumber: String? = nil,
            driverTaxNumber: String? = nil
        ) {
            self.name = name
            self.dateOfBirth = dateOfBirth
            self.driverIdentificationNumber = driverIdentificationNumber
            self.driverTaxNumber = driverTaxNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct DropOff: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.DropOff.Address
        public var time: Int64
        public var locationName: String?

        public init(address: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.DropOff.Address, time: Int64, locationName: String? = nil) {
            self.address = address
            self.time = time
            self.locationName = locationName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Insurances: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var insuranceType: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Insurances.InsuranceType
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var insuranceCompanyName: String?

        public init(
            amount: Int64,
            insuranceType: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Insurances.InsuranceType,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            insuranceCompanyName: String? = nil
        ) {
            self.amount = amount
            self.insuranceType = insuranceType
            self.currency = currency
            self.insuranceCompanyName = insuranceCompanyName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Pickup: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Pickup.Address
        public var time: Int64
        public var locationName: String?

        public init(address: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Pickup.Address, time: Int64, locationName: String? = nil) {
            self.address = address
            self.time = time
            self.locationName = locationName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Total: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var discounts: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.Discounts?
        public var extraCharges: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.ExtraCharges]?
        public var ratePerUnit: Int64?
        public var rateUnit: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.RateUnit?
        public var tax: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.Tax?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            discounts: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.Discounts? = nil,
            extraCharges: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.ExtraCharges]? = nil,
            ratePerUnit: Int64? = nil,
            rateUnit: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.RateUnit? = nil,
            tax: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total.Tax? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.discounts = discounts
            self.extraCharges = extraCharges
            self.ratePerUnit = ratePerUnit
            self.rateUnit = rateUnit
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Vehicle: Hashable, Sendable, Form.Coded {
        public var make: String?
        public var model: String?
        public var odometer: Int64?
        public var type: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Vehicle.TypeValue?
        public var vehicleClass: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Vehicle.VehicleClass?
        public var vehicleIdentificationNumber: String?

        public init(
            make: String? = nil,
            model: String? = nil,
            odometer: Int64? = nil,
            type: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Vehicle.TypeValue? = nil,
            vehicleClass: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Vehicle.VehicleClass? = nil,
            vehicleIdentificationNumber: String? = nil
        ) {
            self.make = make
            self.model = model
            self.odometer = odometer
            self.type = type
            self.vehicleClass = vehicleClass
            self.vehicleIdentificationNumber = vehicleIdentificationNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Accommodation.AccommodationType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Accommodation {
    public enum AccommodationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case apartment
        case cabana
        case house
        case penthouse
        case room
        case standard
        case suite
        case villa
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Host.HostType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Host {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Host {
    public enum HostType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hostel
        case hotel
        case owner
        case rentalAgency = "rental_agency"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Insurances.InsuranceType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Insurances {
    public enum InsuranceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bankruptcy
        case cancelation
        case emergency
        case medical
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total.ExtraCharges.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total.ExtraCharges {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case giftShop = "gift_shop"
        case laundry
        case miniBar = "mini_bar"
        case other
        case phone
        case restaurant
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total.Tax {
    @Form(keys: .snake)
    public struct TaxItems: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var rate: Int64?
        public var type: String?

        public init(amount: Int64? = nil, rate: Int64? = nil, type: String? = nil) {
            self.amount = amount
            self.rate = rate
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var corporateClientCode: String?
        public var coupon: String?

        public init(corporateClientCode: String? = nil, coupon: String? = nil) {
            self.corporateClientCode = corporateClientCode
            self.coupon = coupon
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total {
    @Form(keys: .snake)
    public struct ExtraCharges: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var type: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total.ExtraCharges.TypeValue?

        public init(amount: Int64? = nil, type: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total.ExtraCharges.TypeValue? = nil) {
            self.amount = amount
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var taxExemptIndicator: Bool?
        public var taxItems: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total.Tax.TaxItems]?

        public init(taxExemptIndicator: Bool? = nil, taxItems: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total.Tax.TaxItems]? = nil) {
            self.taxExemptIndicator = taxExemptIndicator
            self.taxItems = taxItems
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Accommodation: Hashable, Sendable, Form.Coded {
        public var accommodationType: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Accommodation.AccommodationType?
        public var bedType: String?
        public var dailyRateAmount: Int64?
        public var nights: Int64?
        public var numberOfRooms: Int64?
        public var rateType: String?
        public var smokingIndicator: Bool?

        public init(
            accommodationType: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Accommodation.AccommodationType? = nil,
            bedType: String? = nil,
            dailyRateAmount: Int64? = nil,
            nights: Int64? = nil,
            numberOfRooms: Int64? = nil,
            rateType: String? = nil,
            smokingIndicator: Bool? = nil
        ) {
            self.accommodationType = accommodationType
            self.bedType = bedType
            self.dailyRateAmount = dailyRateAmount
            self.nights = nights
            self.numberOfRooms = numberOfRooms
            self.rateType = rateType
            self.smokingIndicator = smokingIndicator
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Affiliate: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var name: String?

        public init(code: String? = nil, name: String? = nil) {
            self.code = code
            self.name = name
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Guests: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Host: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Host.Address?
        public var countryOfDomicile: String?
        public var hostReference: String?
        public var hostType: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Host.HostType?
        public var name: String?
        public var numberOfReservations: Int64?
        public var propertyPhoneNumber: String?
        public var registeredAt: Int64?

        public init(
            address: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Host.Address? = nil,
            countryOfDomicile: String? = nil,
            hostReference: String? = nil,
            hostType: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Host.HostType? = nil,
            name: String? = nil,
            numberOfReservations: Int64? = nil,
            propertyPhoneNumber: String? = nil,
            registeredAt: Int64? = nil
        ) {
            self.address = address
            self.countryOfDomicile = countryOfDomicile
            self.hostReference = hostReference
            self.hostType = hostType
            self.name = name
            self.numberOfReservations = numberOfReservations
            self.propertyPhoneNumber = propertyPhoneNumber
            self.registeredAt = registeredAt
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Insurances: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var insuranceType: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Insurances.InsuranceType
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var insuranceCompanyName: String?

        public init(
            amount: Int64,
            insuranceType: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Insurances.InsuranceType,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            insuranceCompanyName: String? = nil
        ) {
            self.amount = amount
            self.insuranceType = insuranceType
            self.currency = currency
            self.insuranceCompanyName = insuranceCompanyName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Total: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var cashAdvances: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var discounts: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total.Discounts?
        public var extraCharges: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total.ExtraCharges]?
        public var prepaidAmount: Int64?
        public var tax: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total.Tax?

        public init(
            amount: Int64,
            cashAdvances: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            discounts: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total.Discounts? = nil,
            extraCharges: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total.ExtraCharges]? = nil,
            prepaidAmount: Int64? = nil,
            tax: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total.Tax? = nil
        ) {
            self.amount = amount
            self.cashAdvances = cashAdvances
            self.currency = currency
            self.discounts = discounts
            self.extraCharges = extraCharges
            self.prepaidAmount = prepaidAmount
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails {
    @Form(keys: .snake)
    public struct CarRentalData: Hashable, Sendable, Form.Coded {
        public var dropOff: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.DropOff
        public var pickup: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Pickup
        public var total: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total
        public var affiliate: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Affiliate?
        public var bookingNumber: String?
        public var carrierName: String?
        public var customerServicePhoneNumber: String?
        public var daysRented: Int64?
        public var distance: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Distance?
        public var drivers: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Drivers]?
        public var insurances: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Insurances]?
        public var noShowIndicator: Bool?
        public var renterName: String?
        public var vehicle: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Vehicle?

        @inline(never)
        public init(
            dropOff: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.DropOff,
            pickup: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Pickup,
            total: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Total,
            affiliate: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Affiliate? = nil,
            bookingNumber: String? = nil,
            carrierName: String? = nil,
            customerServicePhoneNumber: String? = nil,
            daysRented: Int64? = nil,
            distance: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Distance? = nil,
            drivers: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Drivers]? = nil,
            insurances: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Insurances]? = nil,
            noShowIndicator: Bool? = nil,
            renterName: String? = nil,
            vehicle: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData.Vehicle? = nil
        ) {
            self.dropOff = dropOff
            self.pickup = pickup
            self.total = total
            self.affiliate = affiliate
            self.bookingNumber = bookingNumber
            self.carrierName = carrierName
            self.customerServicePhoneNumber = customerServicePhoneNumber
            self.daysRented = daysRented
            self.distance = distance
            self.drivers = drivers
            self.insurances = insurances
            self.noShowIndicator = noShowIndicator
            self.renterName = renterName
            self.vehicle = vehicle
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentDetails {
    @Form(keys: .snake)
    public struct LodgingData: Hashable, Sendable, Form.Coded {
        public var checkinAt: Int64
        public var checkoutAt: Int64
        public var total: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total
        public var accommodation: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Accommodation?
        public var affiliate: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Affiliate?
        public var bookingNumber: String?
        public var customerServicePhoneNumber: String?
        public var fireSafetyActComplianceIndicator: Bool?
        public var guests: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Guests]?
        public var host: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Host?
        public var insurances: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Insurances]?
        public var noShowIndicator: Bool?
        public var renterIdNumber: String?
        public var renterName: String?

        public init(
            checkinAt: Int64,
            checkoutAt: Int64,
            total: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Total,
            accommodation: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Accommodation? = nil,
            affiliate: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Affiliate? = nil,
            bookingNumber: String? = nil,
            customerServicePhoneNumber: String? = nil,
            fireSafetyActComplianceIndicator: Bool? = nil,
            guests: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Guests]? = nil,
            host: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Host? = nil,
            insurances: [StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData.Insurances]? = nil,
            noShowIndicator: Bool? = nil,
            renterIdNumber: String? = nil,
            renterName: String? = nil
        ) {
            self.checkinAt = checkinAt
            self.checkoutAt = checkoutAt
            self.total = total
            self.accommodation = accommodation
            self.affiliate = affiliate
            self.bookingNumber = bookingNumber
            self.customerServicePhoneNumber = customerServicePhoneNumber
            self.fireSafetyActComplianceIndicator = fireSafetyActComplianceIndicator
            self.guests = guests
            self.host = host
            self.insurances = insurances
            self.noShowIndicator = noShowIndicator
            self.renterIdNumber = renterIdNumber
            self.renterName = renterName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.BillingDetails {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Eps.Bank {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Eps {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case arzteUndApothekerBank = "arzte_und_apotheker_bank"
        case austrianAnadiBankAg = "austrian_anadi_bank_ag"
        case bankAustria = "bank_austria"
        case bankhausCarlSpangler = "bankhaus_carl_spangler"
        case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
        case bawagPskAg = "bawag_psk_ag"
        case bksBankAg = "bks_bank_ag"
        case brullKallmusBankAg = "brull_kallmus_bank_ag"
        case btvVierLanderBank = "btv_vier_lander_bank"
        case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
        case deutscheBankAg = "deutsche_bank_ag"
        case dolomitenbank
        case easybankAg = "easybank_ag"
        case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
        case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
        case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
        case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
        case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
        case hypoTirolBankAg = "hypo_tirol_bank_ag"
        case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
        case marchfelderBank = "marchfelder_bank"
        case oberbankAg = "oberbank_ag"
        case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
        case schoellerbankAg = "schoellerbank_ag"
        case spardaBankWien = "sparda_bank_wien"
        case volksbankGruppe = "volksbank_gruppe"
        case volkskreditbankAg = "volkskreditbank_ag"
        case vrBankBraunau = "vr_bank_braunau"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Fpx.Bank {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Fpx {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affinBank = "affin_bank"
        case agrobank
        case allianceBank = "alliance_bank"
        case ambank
        case bankIslam = "bank_islam"
        case bankMuamalat = "bank_muamalat"
        case bankOfChina = "bank_of_china"
        case bankRakyat = "bank_rakyat"
        case bnpParibas = "bnp_paribas"
        case bsn
        case cimb
        case citibank
        case deutscheBank = "deutsche_bank"
        case hongLeongBank = "hong_leong_bank"
        case hsbc
        case kfh
        case maybank2e
        case maybank2u
        case mbsbBank = "mbsb_bank"
        case ocbc
        case pbEnterprise = "pb_enterprise"
        case publicBank = "public_bank"
        case rhb
        case standardChartered = "standard_chartered"
        case uob
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Ideal.Bank {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Ideal {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abnAmro = "abn_amro"
        case adyen
        case asnBank = "asn_bank"
        case bunq
        case buut
        case finom
        case handelsbanken
        case ing
        case knab
        case mollie
        case moneyou
        case n26
        case nn
        case rabobank
        case regiobank
        case revolut
        case snsBank = "sns_bank"
        case triodosBank = "triodos_bank"
        case vanLanschot = "van_lanschot"
        case yoursafe
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Klarna {
    @Form(keys: .snake)
    public struct Dob: Hashable, Sendable, Form.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.NaverPay.Funding {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.NaverPay {
    public enum Funding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case points
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.P24.Bank {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.P24 {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aliorBank = "alior_bank"
        case bankMillennium = "bank_millennium"
        case bankNowyBfgSa = "bank_nowy_bfg_sa"
        case bankPekaoSa = "bank_pekao_sa"
        case bankiSpbdzielcze = "banki_spbdzielcze"
        case blik
        case bnpParibas = "bnp_paribas"
        case boz
        case citiHandlowy = "citi_handlowy"
        case creditAgricole = "credit_agricole"
        case envelobank
        case etransferPocztowy24 = "etransfer_pocztowy24"
        case getinBank = "getin_bank"
        case ideabank
        case ing
        case inteligo
        case mbankMtransfer = "mbank_mtransfer"
        case nestPrzelew = "nest_przelew"
        case noblePay = "noble_pay"
        case pbacZIpko = "pbac_z_ipko"
        case plusBank = "plus_bank"
        case santanderPrzelew24 = "santander_przelew24"
        case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
        case toyotaBank = "toyota_bank"
        case velobank
        case volkswagenBank = "volkswagen_bank"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Sofort.Country {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Sofort {
    public enum Country: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case at = "AT"
        case be = "BE"
        case de = "DE"
        case es = "ES"
        case it = "IT"
        case nl = "NL"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Upi.MandateOptions.AmountType? = nil,
            description: String? = nil,
            endDate: Int64? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.UsBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.UsBankAccount.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.UsBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.UsBankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var institutionNumber: String
        public var transitNumber: String

        public init(accountNumber: String, institutionNumber: String, transitNumber: String) {
            self.accountNumber = accountNumber
            self.institutionNumber = institutionNumber
            self.transitNumber = transitNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct AuBecsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bsbNumber: String

        public init(accountNumber: String, bsbNumber: String) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var sortCode: String?

        public init(accountNumber: String? = nil, sortCode: String? = nil) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.BillingDetails.Address>?
        public var email: Stripe.Change<String>?
        public var name: Stripe.Change<String>?
        public var phone: Stripe.Change<String>?
        public var taxId: String?

        public init(
            address: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.BillingDetails.Address>? = nil,
            email: Stripe.Change<String>? = nil,
            name: Stripe.Change<String>? = nil,
            phone: Stripe.Change<String>? = nil,
            taxId: String? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
            self.taxId = taxId
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var taxId: String

        public init(taxId: String) {
            self.taxId = taxId
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Eps.Bank?

        public init(bank: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Eps.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Fpx.Bank

        public init(bank: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Fpx.Bank) {
            self.bank = bank
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Ideal.Bank?

        public init(bank: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Ideal.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var dob: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Klarna.Dob?

        public init(dob: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Klarna.Dob? = nil) {
            self.dob = dob
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var funding: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.NaverPay.Funding?

        public init(funding: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.NaverPay.Funding? = nil) {
            self.funding = funding
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct NzBankAccount: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bankCode: String
        public var branchCode: String
        public var suffix: String
        public var accountHolderName: String?
        public var reference: String?

        public init(accountNumber: String, bankCode: String, branchCode: String, suffix: String, accountHolderName: String? = nil, reference: String? = nil) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.branchCode = branchCode
            self.suffix = suffix
            self.accountHolderName = accountHolderName
            self.reference = reference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.P24.Bank?

        public init(bank: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.P24.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var bsbNumber: String?
        public var payId: String?

        public init(accountNumber: String? = nil, bsbNumber: String? = nil, payId: String? = nil) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
            self.payId = payId
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct RadarOptions: Hashable, Sendable, Form.Coded {
        public var session: String?

        public init(session: String? = nil) {
            self.session = session
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var iban: String

        public init(iban: String) {
            self.iban = iban
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var country: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Sofort.Country

        public init(country: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Sofort.Country) {
            self.country = country
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case cashapp
        case crypto
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case link
        case mbWay = "mb_way"
        case mobilepay
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case oxxo
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Upi.MandateOptions?

        public init(mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Upi.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var accountHolderType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.UsBankAccount.AccountHolderType?
        public var accountNumber: String?
        public var accountType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.UsBankAccount.AccountType?
        public var financialConnectionsAccount: String?
        public var routingNumber: String?
        public var token: String?

        public init(
            accountHolderType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.UsBankAccount.AccountHolderType? = nil,
            accountNumber: String? = nil,
            accountType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.UsBankAccount.AccountType? = nil,
            financialConnectionsAccount: String? = nil,
            routingNumber: String? = nil,
            token: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.financialConnectionsAccount = financialConnectionsAccount
            self.routingNumber = routingNumber
            self.token = token
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case combined
        case interval
        case sporadic
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum TransactionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case personal
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var customMandateUrl: Stripe.Change<String>?
        public var intervalDescription: String?
        public var paymentSchedule: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule?
        public var transactionType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType?

        public init(
            customMandateUrl: Stripe.Change<String>? = nil,
            intervalDescription: String? = nil,
            paymentSchedule: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule? = nil,
            transactionType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType? = nil
        ) {
            self.customMandateUrl = customMandateUrl
            self.intervalDescription = intervalDescription
            self.paymentSchedule = paymentSchedule
            self.transactionType = transactionType
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Alipay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Alipay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AmazonPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AmazonPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AuBecsDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AuBecsDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.BacsDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.BacsDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.BacsDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Bancontact.PreferredLanguage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Bancontact.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Bancontact {
    public enum PreferredLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case de
        case en
        case fr
        case nl
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Bancontact {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Billie.CompanyDetails {
    @Form(keys: .snake)
    public struct RegisteredAddress: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Billie.CompanyDetails {
    public enum RegistrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chEin = "ch_ein"
        case deHrb = "de_hrb"
        case dkCvr = "dk_cvr"
        case esCif = "es_cif"
        case fiTunnus = "fi_tunnus"
        case frSiren = "fr_siren"
        case frSiret = "fr_siret"
        case itRea = "it_rea"
        case nlKvk = "nl_kvk"
        case noOrgNumber = "no_org_number"
        case noPno = "no_pno"
        case seOrgNumber = "se_org_number"
        case sePno = "se_pno"
        case ukCrn = "uk_crn"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Billie {
    @Form(keys: .snake)
    public struct CompanyDetails: Hashable, Sendable, Form.Coded {
        public var registeredAddress: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>?
        public var registeredName: String?
        public var registrationNumber: String?
        public var registrationType: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>?
        public var vat: String?

        public init(
            registeredAddress: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>? = nil,
            registeredName: String? = nil,
            registrationNumber: String? = nil,
            registrationType: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>? = nil,
            vat: String? = nil
        ) {
            self.registeredAddress = registeredAddress
            self.registeredName = registeredName
            self.registrationNumber = registrationNumber
            self.registrationType = registrationType
            self.vat = vat
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Blik.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Blik {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Blik {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Boleto.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Boleto {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.Installments.Plan.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.Installments.Plan {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bonus
        case fixedCount = "fixed_count"
        case revolving
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.Installments {
    @Form(keys: .snake)
    public struct Plan: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.Installments.Plan.TypeValue
        public var count: Int64?
        public var interval: String?

        public init(type: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.Installments.Plan.TypeValue, count: Int64? = nil, interval: String? = nil) {
            self.type = type
            self.count = count
            self.interval = interval
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case sporadic
        case week
        case year
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.Network {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestExtendedAuthorization {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestIncrementalAuthorization {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestMulticapture {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestOvercapture {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestThreeDSecure {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.SetupCredentialUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.StoredCredentialUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.ExemptionIndicator {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires {
    public enum CbAvalgo: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
        case _2 = "2"
        case _3 = "3"
        case _4 = "4"
        case a = "A"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions {
    @Form(keys: .snake)
    public struct CartesBancaires: Hashable, Sendable, Form.Coded {
        public var cbAvalgo: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo
        public var cbExemption: String?
        public var cbScore: Int64?

        public init(
            cbAvalgo: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo,
            cbExemption: String? = nil,
            cbScore: Int64? = nil
        ) {
            self.cbAvalgo = cbAvalgo
            self.cbExemption = cbExemption
            self.cbScore = cbScore
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.Version {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure {
    public enum AresTransStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a = "A"
        case c = "C"
        case i = "I"
        case n = "N"
        case r = "R"
        case u = "U"
        case y = "Y"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure {
    public enum ElectronicCommerceIndicator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _01 = "01"
        case _02 = "02"
        case _05 = "05"
        case _06 = "06"
        case _07 = "07"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure {
    public enum ExemptionIndicator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lowRisk = "low_risk"
        case none
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure {
    @Form(keys: .snake)
    public struct NetworkOptions: Hashable, Sendable, Form.Coded {
        public var cartesBancaires: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires?

        public init(cartesBancaires: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires? = nil) {
            self.cartesBancaires = cartesBancaires
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure {
    public enum Version: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _102 = "1.0.2"
        case _210 = "2.1.0"
        case _220 = "2.2.0"
        case _230 = "2.3.0"
        case _231 = "2.3.1"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct Installments: Hashable, Sendable, Form.Coded {
        public var enabled: Bool?
        public var plan: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.Installments.Plan>?

        public init(enabled: Bool? = nil, plan: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.Installments.Plan>? = nil) {
            self.enabled = enabled
            self.plan = plan
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var amountType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions.AmountType
        public var interval: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions.Interval
        public var reference: String
        public var startDate: Int64
        public var description: String?
        public var endDate: Int64?
        public var intervalCount: Int64?
        public var supportedTypes: [String]?

        public init(
            amount: Int64,
            amountType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions.AmountType,
            interval: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions.Interval,
            reference: String,
            startDate: Int64,
            description: String? = nil,
            endDate: Int64? = nil,
            intervalCount: Int64? = nil,
            supportedTypes: [String]? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.interval = interval
            self.reference = reference
            self.startDate = startDate
            self.description = description
            self.endDate = endDate
            self.intervalCount = intervalCount
            self.supportedTypes = supportedTypes
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case amex
        case cartesBancaires = "cartes_bancaires"
        case diners
        case discover
        case eftposAu = "eftpos_au"
        case girocard
        case interac
        case jcb
        case link
        case mastercard
        case unionpay
        case unknown
        case visa
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card {
    public enum RequestExtendedAuthorization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card {
    public enum RequestIncrementalAuthorization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card {
    public enum RequestMulticapture: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card {
    public enum RequestOvercapture: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card {
    public enum RequestThreeDSecure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case automatic
        case challenge
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card {
    public enum SetupCredentialUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card {
    public enum StoredCredentialUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct ThreeDSecure: Hashable, Sendable, Form.Coded {
        public var cryptogram: String
        public var transactionId: String
        public var version: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.Version
        public var aresTransStatus: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus?
        public var electronicCommerceIndicator: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator?
        public var exemptionIndicator: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.ExemptionIndicator?
        public var networkOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions?
        public var requestorChallengeIndicator: String?

        public init(
            cryptogram: String,
            transactionId: String,
            version: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.Version,
            aresTransStatus: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus? = nil,
            electronicCommerceIndicator: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator? = nil,
            exemptionIndicator: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.ExemptionIndicator? = nil,
            networkOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions? = nil,
            requestorChallengeIndicator: String? = nil
        ) {
            self.cryptogram = cryptogram
            self.transactionId = transactionId
            self.version = version
            self.aresTransStatus = aresTransStatus
            self.electronicCommerceIndicator = electronicCommerceIndicator
            self.exemptionIndicator = exemptionIndicator
            self.networkOptions = networkOptions
            self.requestorChallengeIndicator = requestorChallengeIndicator
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CardPresent.CaptureMethod {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CardPresent.Routing.RequestedPriority {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CardPresent.Routing {
    public enum RequestedPriority: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case domestic
        case international
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CardPresent {
    public enum CaptureMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case manual
        case manualPreferred = "manual_preferred"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CardPresent {
    @Form(keys: .snake)
    public struct Routing: Hashable, Sendable, Form.Coded {
        public var requestedPriority: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CardPresent.Routing.RequestedPriority?

        public init(requestedPriority: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CardPresent.Routing.RequestedPriority? = nil) {
            self.requestedPriority = requestedPriority
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Cashapp.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Cashapp {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.RequestedAddressTypes {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer {
    @Form(keys: .snake)
    public struct EuBankTransfer: Hashable, Sendable, Form.Coded {
        public var country: String

        public init(country: String) {
            self.country = country
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer {
    public enum RequestedAddressTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aba
        case iban
        case sepa
        case sortCode = "sort_code"
        case spei
        case swift
        case zengin
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case euBankTransfer = "eu_bank_transfer"
        case gbBankTransfer = "gb_bank_transfer"
        case jpBankTransfer = "jp_bank_transfer"
        case mxBankTransfer = "mx_bank_transfer"
        case usBankTransfer = "us_bank_transfer"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance {
    @Form(keys: .snake)
    public struct BankTransfer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.TypeValue
        public var euBankTransfer: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer?
        public var requestedAddressTypes: [StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.RequestedAddressTypes]?

        public init(
            type: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.TypeValue,
            euBankTransfer: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer? = nil,
            requestedAddressTypes: [StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer.RequestedAddressTypes]? = nil
        ) {
            self.type = type
            self.euBankTransfer = euBankTransfer
            self.requestedAddressTypes = requestedAddressTypes
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Ideal.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Ideal {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.KakaoPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.KakaoPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.OnDemand {
    public enum PurchaseInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.PreferredLocale {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions {
    @Form(keys: .snake)
    public struct NextBilling: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var date: String

        public init(amount: Int64, date: String) {
            self.amount = amount
            self.date = date
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna {
    @Form(keys: .snake)
    public struct OnDemand: Hashable, Sendable, Form.Coded {
        public var averageAmount: Int64?
        public var maximumAmount: Int64?
        public var minimumAmount: Int64?
        public var purchaseInterval: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval?
        public var purchaseIntervalCount: Int64?

        public init(
            averageAmount: Int64? = nil,
            maximumAmount: Int64? = nil,
            minimumAmount: Int64? = nil,
            purchaseInterval: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval? = nil,
            purchaseIntervalCount: Int64? = nil
        ) {
            self.averageAmount = averageAmount
            self.maximumAmount = maximumAmount
            self.minimumAmount = minimumAmount
            self.purchaseInterval = purchaseInterval
            self.purchaseIntervalCount = purchaseIntervalCount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna {
    public enum PreferredLocale: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case csCz = "cs-CZ"
        case daDk = "da-DK"
        case deAt = "de-AT"
        case deCh = "de-CH"
        case deDe = "de-DE"
        case elGr = "el-GR"
        case enAt = "en-AT"
        case enAu = "en-AU"
        case enBe = "en-BE"
        case enCa = "en-CA"
        case enCh = "en-CH"
        case enCz = "en-CZ"
        case enDe = "en-DE"
        case enDk = "en-DK"
        case enEs = "en-ES"
        case enFi = "en-FI"
        case enFr = "en-FR"
        case enGb = "en-GB"
        case enGr = "en-GR"
        case enIe = "en-IE"
        case enIt = "en-IT"
        case enNl = "en-NL"
        case enNo = "en-NO"
        case enNz = "en-NZ"
        case enPl = "en-PL"
        case enPt = "en-PT"
        case enRo = "en-RO"
        case enSe = "en-SE"
        case enUs = "en-US"
        case esEs = "es-ES"
        case esUs = "es-US"
        case fiFi = "fi-FI"
        case frBe = "fr-BE"
        case frCa = "fr-CA"
        case frCh = "fr-CH"
        case frFr = "fr-FR"
        case itCh = "it-CH"
        case itIt = "it-IT"
        case nbNo = "nb-NO"
        case nlBe = "nl-BE"
        case nlNl = "nl-NL"
        case plPl = "pl-PL"
        case ptPt = "pt-PT"
        case roRo = "ro-RO"
        case svFi = "sv-FI"
        case svSe = "sv-SE"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna {
    @Form(keys: .snake)
    public struct Subscriptions: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.Interval
        public var reference: String
        public var intervalCount: Int64?
        public var name: String?
        public var nextBilling: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.NextBilling?

        public init(
            interval: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.Interval,
            reference: String,
            intervalCount: Int64? = nil,
            name: String? = nil,
            nextBilling: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions.NextBilling? = nil
        ) {
            self.interval = interval
            self.reference = reference
            self.intervalCount = intervalCount
            self.name = name
            self.nextBilling = nextBilling
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.KrCard.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.KrCard {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Link.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Link {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.NaverPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.NaverPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.NzBankAccount.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.NzBankAccount {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Paypal.PreferredLocale {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Paypal.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Paypal {
    public enum PreferredLocale: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case csCz = "cs-CZ"
        case daDk = "da-DK"
        case deAt = "de-AT"
        case deDe = "de-DE"
        case deLu = "de-LU"
        case elGr = "el-GR"
        case enGb = "en-GB"
        case enUs = "en-US"
        case esEs = "es-ES"
        case fiFi = "fi-FI"
        case frBe = "fr-BE"
        case frFr = "fr-FR"
        case frLu = "fr-LU"
        case huHu = "hu-HU"
        case itIt = "it-IT"
        case nlBe = "nl-BE"
        case nlNl = "nl-NL"
        case plPl = "pl-PL"
        case ptPt = "pt-PT"
        case skSk = "sk-SK"
        case svSe = "sv-SE"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Paypal {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adhoc
        case annual
        case daily
        case fortnightly
        case monthly
        case quarterly
        case semiAnnual = "semi_annual"
        case weekly
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions {
    public enum Purpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dependantSupport = "dependant_support"
        case government
        case loan
        case mortgage
        case other
        case pension
        case personal
        case retail
        case salary
        case tax
        case utility
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Stripe.Change<Int64>?
        public var amountType: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.AmountType>?
        public var endDate: Stripe.Change<String>?
        public var paymentSchedule: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>?
        public var paymentsPerPeriod: Stripe.Change<Int64>?
        public var purpose: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.Purpose>?

        public init(
            amount: Stripe.Change<Int64>? = nil,
            amountType: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.AmountType>? = nil,
            endDate: Stripe.Change<String>? = nil,
            paymentSchedule: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>? = nil,
            paymentsPerPeriod: Stripe.Change<Int64>? = nil,
            purpose: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions.Purpose>? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
            self.paymentsPerPeriod = paymentsPerPeriod
            self.purpose = purpose
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case halfyearly
        case monthly
        case quarterly
        case weekly
        case yearly
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountIncludesIof: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof?
        public var amountType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountType?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var endDate: String?
        public var paymentSchedule: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule?
        public var reference: String?
        public var startDate: String?

        public init(
            amount: Int64? = nil,
            amountIncludesIof: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof? = nil,
            amountType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.AmountType? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            endDate: String? = nil,
            paymentSchedule: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule? = nil,
            reference: String? = nil,
            startDate: String? = nil
        ) {
            self.amount = amount
            self.amountIncludesIof = amountIncludesIof
            self.amountType = amountType
            self.currency = currency
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
            self.reference = reference
            self.startDate = startDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.RevolutPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.RevolutPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Satispay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Satispay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.SepaDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.SepaDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.SepaDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sofort.PreferredLanguage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sofort.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sofort {
    public enum PreferredLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case de
        case en
        case es
        case fr
        case it
        case nl
        case pl
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sofort {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Twint.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Twint {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Upi.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Upi.MandateOptions.AmountType? = nil,
            description: String? = nil,
            endDate: Int64? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Upi {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters {
    public enum AccountSubcategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    @Form(keys: .snake)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var accountSubcategories: [StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]?

        public init(accountSubcategories: [StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]? = nil) {
            self.accountSubcategories = accountSubcategories
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Permissions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod = "payment_method"
        case transactions
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Prefetch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case transactions
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.Networks.Requested {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.Networks {
    public enum Requested: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
        case usDomesticWire = "us_domestic_wire"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.TransactionPurpose {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct FinancialConnections: Hashable, Sendable, Form.Coded {
        public var filters: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters?
        public var permissions: [StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]?
        public var prefetch: [StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]?
        public var returnUrl: String?

        public init(
            filters: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters? = nil,
            permissions: [StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]? = nil,
            prefetch: [StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]? = nil,
            returnUrl: String? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var collectionMethod: String?

        public init(collectionMethod: String? = nil) {
            self.collectionMethod = collectionMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct Networks: Hashable, Sendable, Form.Coded {
        public var requested: [StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.Networks.Requested]?

        public init(requested: [StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.Networks.Requested]? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount {
    public enum TransactionPurpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case goods
        case other
        case services
        case unspecified
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.WechatPay.Client {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.WechatPay {
    public enum Client: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case android
        case ios
        case web
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.SetupFutureUsage>?
        public var targetDate: String?
        public var verificationMethod: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.VerificationMethod?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.SetupFutureUsage>? = nil,
            targetDate: String? = nil,
            verificationMethod: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit.VerificationMethod? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Affirm: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var preferredLocale: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, preferredLocale: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.preferredLocale = preferredLocale
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AfterpayClearpay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var reference: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, reference: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.reference = reference
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Alipay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Alipay.SetupFutureUsage>?

        public init(setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Alipay.SetupFutureUsage>? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Alma: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AmazonPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AmazonPay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AmazonPay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AuBecsDebit: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AuBecsDebit.SetupFutureUsage>?
        public var targetDate: String?

        public init(setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AuBecsDebit.SetupFutureUsage>? = nil, targetDate: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.BacsDebit.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.BacsDebit.SetupFutureUsage>?
        public var targetDate: String?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.BacsDebit.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.BacsDebit.SetupFutureUsage>? = nil,
            targetDate: String? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Bancontact: Hashable, Sendable, Form.Coded {
        public var preferredLanguage: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Bancontact.PreferredLanguage?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Bancontact.SetupFutureUsage>?

        public init(
            preferredLanguage: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Bancontact.PreferredLanguage? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Bancontact.SetupFutureUsage>? = nil
        ) {
            self.preferredLanguage = preferredLanguage
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Billie: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var companyDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Billie.CompanyDetails>?
        public var reference: String?

        public init(
            captureMethod: String? = nil,
            companyDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Billie.CompanyDetails>? = nil,
            reference: String? = nil
        ) {
            self.captureMethod = captureMethod
            self.companyDetails = companyDetails
            self.reference = reference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Blik: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Blik.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Blik.SetupFutureUsage>?

        public init(
            code: String? = nil,
            mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Blik.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Blik.SetupFutureUsage>? = nil
        ) {
            self.code = code
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var expiresAfterDays: Int64?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Boleto.SetupFutureUsage>?

        public init(expiresAfterDays: Int64? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Boleto.SetupFutureUsage>? = nil) {
            self.expiresAfterDays = expiresAfterDays
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var cvcToken: String?
        public var installments: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.Installments?
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions?
        public var network: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.Network?
        public var requestExtendedAuthorization: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestExtendedAuthorization?
        public var requestIncrementalAuthorization: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestIncrementalAuthorization?
        public var requestMulticapture: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestMulticapture?
        public var requestOvercapture: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestOvercapture?
        public var requestThreeDSecure: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestThreeDSecure?
        public var requireCvcRecollection: Bool?
        public var setupCredentialUsage: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.SetupCredentialUsage?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.SetupFutureUsage>?
        public var statementDescriptorSuffixKana: Stripe.Change<String>?
        public var statementDescriptorSuffixKanji: Stripe.Change<String>?
        public var storedCredentialUsage: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.StoredCredentialUsage?
        public var threeDSecure: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure?

        @inline(never)
        public init(
            captureMethod: String? = nil,
            cvcToken: String? = nil,
            installments: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.Installments? = nil,
            mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.MandateOptions? = nil,
            network: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.Network? = nil,
            requestExtendedAuthorization: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestExtendedAuthorization? = nil,
            requestIncrementalAuthorization: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestIncrementalAuthorization? = nil,
            requestMulticapture: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestMulticapture? = nil,
            requestOvercapture: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestOvercapture? = nil,
            requestThreeDSecure: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.RequestThreeDSecure? = nil,
            requireCvcRecollection: Bool? = nil,
            setupCredentialUsage: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.SetupCredentialUsage? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.SetupFutureUsage>? = nil,
            statementDescriptorSuffixKana: Stripe.Change<String>? = nil,
            statementDescriptorSuffixKanji: Stripe.Change<String>? = nil,
            storedCredentialUsage: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.StoredCredentialUsage? = nil,
            threeDSecure: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card.ThreeDSecure? = nil
        ) {
            self.captureMethod = captureMethod
            self.cvcToken = cvcToken
            self.installments = installments
            self.mandateOptions = mandateOptions
            self.network = network
            self.requestExtendedAuthorization = requestExtendedAuthorization
            self.requestIncrementalAuthorization = requestIncrementalAuthorization
            self.requestMulticapture = requestMulticapture
            self.requestOvercapture = requestOvercapture
            self.requestThreeDSecure = requestThreeDSecure
            self.requireCvcRecollection = requireCvcRecollection
            self.setupCredentialUsage = setupCredentialUsage
            self.setupFutureUsage = setupFutureUsage
            self.statementDescriptorSuffixKana = statementDescriptorSuffixKana
            self.statementDescriptorSuffixKanji = statementDescriptorSuffixKanji
            self.storedCredentialUsage = storedCredentialUsage
            self.threeDSecure = threeDSecure
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CardPresent: Hashable, Sendable, Form.Coded {
        public var captureMethod: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CardPresent.CaptureMethod?
        public var requestExtendedAuthorization: Bool?
        public var requestIncrementalAuthorizationSupport: Bool?
        public var routing: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CardPresent.Routing?

        public init(
            captureMethod: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CardPresent.CaptureMethod? = nil,
            requestExtendedAuthorization: Bool? = nil,
            requestIncrementalAuthorizationSupport: Bool? = nil,
            routing: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CardPresent.Routing? = nil
        ) {
            self.captureMethod = captureMethod
            self.requestExtendedAuthorization = requestExtendedAuthorization
            self.requestIncrementalAuthorizationSupport = requestIncrementalAuthorizationSupport
            self.routing = routing
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Cashapp: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Cashapp.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Cashapp.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Crypto: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CustomerBalance: Hashable, Sendable, Form.Coded {
        public var bankTransfer: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer?
        public var fundingType: String?
        public var setupFutureUsage: String?

        public init(
            bankTransfer: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance.BankTransfer? = nil,
            fundingType: String? = nil,
            setupFutureUsage: String? = nil
        ) {
            self.bankTransfer = bankTransfer
            self.fundingType = fundingType
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Giropay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Grabpay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Ideal.SetupFutureUsage>?

        public init(setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Ideal.SetupFutureUsage>? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct KakaoPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.KakaoPay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.KakaoPay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var onDemand: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.OnDemand?
        public var preferredLocale: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.PreferredLocale?
        public var setupFutureUsage: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.SetupFutureUsage?
        public var subscriptions: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions]>?

        public init(
            captureMethod: String? = nil,
            onDemand: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.OnDemand? = nil,
            preferredLocale: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.PreferredLocale? = nil,
            setupFutureUsage: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.SetupFutureUsage? = nil,
            subscriptions: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna.Subscriptions]>? = nil
        ) {
            self.captureMethod = captureMethod
            self.onDemand = onDemand
            self.preferredLocale = preferredLocale
            self.setupFutureUsage = setupFutureUsage
            self.subscriptions = subscriptions
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Konbini: Hashable, Sendable, Form.Coded {
        public var confirmationNumber: Stripe.Change<String>?
        public var expiresAfterDays: Stripe.Change<Int64>?
        public var expiresAt: Stripe.Change<Int64>?
        public var productDescription: Stripe.Change<String>?
        public var setupFutureUsage: String?

        public init(
            confirmationNumber: Stripe.Change<String>? = nil,
            expiresAfterDays: Stripe.Change<Int64>? = nil,
            expiresAt: Stripe.Change<Int64>? = nil,
            productDescription: Stripe.Change<String>? = nil,
            setupFutureUsage: String? = nil
        ) {
            self.confirmationNumber = confirmationNumber
            self.expiresAfterDays = expiresAfterDays
            self.expiresAt = expiresAt
            self.productDescription = productDescription
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct KrCard: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.KrCard.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.KrCard.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Link: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Link.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Link.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct MbWay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Mobilepay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Multibanco: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.NaverPay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.NaverPay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct NzBankAccount: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.NzBankAccount.SetupFutureUsage>?
        public var targetDate: String?

        public init(setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.NzBankAccount.SetupFutureUsage>? = nil, targetDate: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Oxxo: Hashable, Sendable, Form.Coded {
        public var expiresAfterDays: Int64?
        public var setupFutureUsage: String?

        public init(expiresAfterDays: Int64? = nil, setupFutureUsage: String? = nil) {
            self.expiresAfterDays = expiresAfterDays
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?
        public var tosShownAndAccepted: Bool?

        public init(setupFutureUsage: String? = nil, tosShownAndAccepted: Bool? = nil) {
            self.setupFutureUsage = setupFutureUsage
            self.tosShownAndAccepted = tosShownAndAccepted
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payco: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paynow: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var preferredLocale: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Paypal.PreferredLocale?
        public var reference: String?
        public var riskCorrelationId: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Paypal.SetupFutureUsage>?

        public init(
            captureMethod: String? = nil,
            preferredLocale: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Paypal.PreferredLocale? = nil,
            reference: String? = nil,
            riskCorrelationId: String? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Paypal.SetupFutureUsage>? = nil
        ) {
            self.captureMethod = captureMethod
            self.preferredLocale = preferredLocale
            self.reference = reference
            self.riskCorrelationId = riskCorrelationId
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.SetupFutureUsage>?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto.SetupFutureUsage>? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Pix: Hashable, Sendable, Form.Coded {
        public var amountIncludesIof: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.AmountIncludesIof?
        public var expiresAfterSeconds: Int64?
        public var expiresAt: Int64?
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions?
        public var setupFutureUsage: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.SetupFutureUsage?

        public init(
            amountIncludesIof: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.AmountIncludesIof? = nil,
            expiresAfterSeconds: Int64? = nil,
            expiresAt: Int64? = nil,
            mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.MandateOptions? = nil,
            setupFutureUsage: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix.SetupFutureUsage? = nil
        ) {
            self.amountIncludesIof = amountIncludesIof
            self.expiresAfterSeconds = expiresAfterSeconds
            self.expiresAt = expiresAt
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Promptpay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct RevolutPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.RevolutPay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.RevolutPay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct SamsungPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Satispay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Satispay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Satispay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Scalapay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.SepaDebit.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.SepaDebit.SetupFutureUsage>?
        public var targetDate: String?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.SepaDebit.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.SepaDebit.SetupFutureUsage>? = nil,
            targetDate: String? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Sequra: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var preferredLanguage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sofort.PreferredLanguage>?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sofort.SetupFutureUsage>?

        public init(
            preferredLanguage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sofort.PreferredLanguage>? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sofort.SetupFutureUsage>? = nil
        ) {
            self.preferredLanguage = preferredLanguage
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Sunbit: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Swish: Hashable, Sendable, Form.Coded {
        public var reference: Stripe.Change<String>?
        public var setupFutureUsage: String?

        public init(reference: Stripe.Change<String>? = nil, setupFutureUsage: String? = nil) {
            self.reference = reference
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Twint: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Twint.SetupFutureUsage?

        public init(setupFutureUsage: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Twint.SetupFutureUsage? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Upi.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Upi.SetupFutureUsage>?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Upi.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Upi.SetupFutureUsage>? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var financialConnections: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections?
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.MandateOptions?
        public var networks: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.Networks?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.SetupFutureUsage>?
        public var targetDate: String?
        public var transactionPurpose: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.TransactionPurpose>?
        public var verificationMethod: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.VerificationMethod?

        public init(
            financialConnections: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.FinancialConnections? = nil,
            mandateOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.MandateOptions? = nil,
            networks: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.Networks? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.SetupFutureUsage>? = nil,
            targetDate: String? = nil,
            transactionPurpose: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.TransactionPurpose>? = nil,
            verificationMethod: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.mandateOptions = mandateOptions
            self.networks = networks
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
            self.transactionPurpose = transactionPurpose
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct WechatPay: Hashable, Sendable, Form.Coded {
        public var appId: String?
        public var client: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.WechatPay.Client?
        public var setupFutureUsage: String?

        public init(appId: String? = nil, client: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.WechatPay.Client? = nil, setupFutureUsage: String? = nil) {
            self.appId = appId
            self.client = client
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Wero: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Zip: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Create.Shipping {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create.TransferData {
    @Form(keys: .snake)
    public struct PaymentData: Hashable, Sendable, Form.Coded {
        public var description: String?
        public var metadata: Stripe.Change<[String: String]>?

        public init(description: String? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.description = description
            self.metadata = metadata
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    public enum AllowedPaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case bokuPromptpay = "boku_promptpay"
        case boleto
        case capchasePay = "capchase_pay"
        case card
        case cardPresent = "card_present"
        case cashapp
        case checkScan = "check_scan"
        case clickToPay = "click_to_pay"
        case crypto
        case customerBalance = "customer_balance"
        case demoPay = "demo_pay"
        case duitnow
        case dummyAuthPush = "dummy_auth_push"
        case dummyPassthroughCard = "dummy_passthrough_card"
        case edenred
        case eps
        case fpx
        case gcash
        case getbalance
        case giftCard = "gift_card"
        case giropay
        case gopay
        case grabpay
        case idBankTransfer = "id_bank_transfer"
        case ideal
        case interacPresent = "interac_present"
        case kakaoPay = "kakao_pay"
        case klarna
        case knet
        case konbini
        case krCard = "kr_card"
        case krMarket = "kr_market"
        case kriya
        case link
        case mbWay = "mb_way"
        case mobilepay
        case momo
        case mondu
        case multibanco
        case naverPay = "naver_pay"
        case netbanking
        case ngBank = "ng_bank"
        case ngBankTransfer = "ng_bank_transfer"
        case ngCard = "ng_card"
        case ngMarket = "ng_market"
        case ngUssd = "ng_ussd"
        case ngWallet = "ng_wallet"
        case nzBankAccount = "nz_bank_account"
        case octopus
        case oxxo
        case p24
        case paperCheck = "paper_check"
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case qris
        case rechnung
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case shopPay = "shop_pay"
        case shopeepay
        case sofort
        case southKoreaMarket = "south_korea_market"
        case stripeBalance = "stripe_balance"
        case sunbit
        case swish
        case tamara
        case testPay = "test_pay"
        case touchNGo = "touch_n_go"
        case truemoney
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case usCashVoucher = "us_cash_voucher"
        case vipps
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    @Form(keys: .snake)
    public struct AmountDetails: Hashable, Sendable, Form.Coded {
        public var discountAmount: Stripe.Change<Int64>?
        public var enforceArithmeticValidation: Bool?
        public var lineItems: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems]>?
        public var shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.AmountDetails.Shipping>?
        public var tax: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.AmountDetails.Tax>?

        public init(
            discountAmount: Stripe.Change<Int64>? = nil,
            enforceArithmeticValidation: Bool? = nil,
            lineItems: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Create.AmountDetails.LineItems]>? = nil,
            shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.AmountDetails.Shipping>? = nil,
            tax: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.AmountDetails.Tax>? = nil
        ) {
            self.discountAmount = discountAmount
            self.enforceArithmeticValidation = enforceArithmeticValidation
            self.lineItems = lineItems
            self.shipping = shipping
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    @Form(keys: .snake)
    public struct AutomaticPaymentMethods: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var allowRedirects: StripeContracts5.PaymentIntents.Request.Create.AutomaticPaymentMethods.AllowRedirects?

        public init(enabled: Bool, allowRedirects: StripeContracts5.PaymentIntents.Request.Create.AutomaticPaymentMethods.AllowRedirects? = nil) {
            self.enabled = enabled
            self.allowRedirects = allowRedirects
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    public enum CaptureMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case automaticAsync = "automatic_async"
        case manual
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    public enum ConfirmationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case manual
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    public enum ExcludedPaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case mbWay = "mb_way"
        case mobilepay
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case oxxo
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    @Form(keys: .snake)
    public struct Hooks: Hashable, Sendable, Form.Coded {
        public var inputs: StripeContracts5.PaymentIntents.Request.Create.Hooks.Inputs?

        public init(inputs: StripeContracts5.PaymentIntents.Request.Create.Hooks.Inputs? = nil) {
            self.inputs = inputs
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    @Form(keys: .snake)
    public struct MandateData: Hashable, Sendable, Form.Coded {
        public var customerAcceptance: StripeContracts5.PaymentIntents.Request.Create.MandateData.CustomerAcceptance

        public init(customerAcceptance: StripeContracts5.PaymentIntents.Request.Create.MandateData.CustomerAcceptance) {
            self.customerAcceptance = customerAcceptance
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    public indirect enum OffSession: Hashable, Sendable, Form.Coded {
        case flag(Bool)
        case choice(StripeContracts5.PaymentIntents.Request.Create.OffSession.Choice)
        case other(String)
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    @Form(keys: .snake)
    public struct PaymentDetails: Hashable, Sendable, Form.Coded {
        public var carRentalData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData]>?
        public var customerReference: Stripe.Change<String>?
        public var lodgingData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData]>?
        public var orderReference: Stripe.Change<String>?

        public init(
            carRentalData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.CarRentalData]>? = nil,
            customerReference: Stripe.Change<String>? = nil,
            lodgingData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Create.PaymentDetails.LodgingData]>? = nil,
            orderReference: Stripe.Change<String>? = nil
        ) {
            self.carRentalData = carRentalData
            self.customerReference = customerReference
            self.lodgingData = lodgingData
            self.orderReference = orderReference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethodData: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.TypeValue
        public var acssDebit: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.AcssDebit?
        public var affirm: [String: String]?
        public var afterpayClearpay: [String: String]?
        public var alipay: [String: String]?
        public var allowRedisplay: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.AllowRedisplay?
        public var alma: [String: String]?
        public var amazonPay: [String: String]?
        public var auBecsDebit: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.AuBecsDebit?
        public var bacsDebit: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.BacsDebit?
        public var bancontact: [String: String]?
        public var billie: [String: String]?
        public var billingDetails: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.BillingDetails?
        public var bizum: [String: String]?
        public var blik: [String: String]?
        public var boleto: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Boleto?
        public var cashapp: [String: String]?
        public var crypto: [String: String]?
        public var customerBalance: [String: String]?
        public var eps: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Eps?
        public var fpx: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Fpx?
        public var giropay: [String: String]?
        public var grabpay: [String: String]?
        public var ideal: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Ideal?
        public var interacPresent: [String: String]?
        public var kakaoPay: [String: String]?
        public var klarna: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Klarna?
        public var konbini: [String: String]?
        public var krCard: [String: String]?
        public var link: [String: String]?
        public var mbWay: [String: String]?
        public var metadata: [String: String]?
        public var mobilepay: [String: String]?
        public var multibanco: [String: String]?
        public var naverPay: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.NaverPay?
        public var nzBankAccount: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.NzBankAccount?
        public var oxxo: [String: String]?
        public var p24: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.P24?
        public var payByBank: [String: String]?
        public var payco: [String: String]?
        public var paynow: [String: String]?
        public var paypal: [String: String]?
        public var paypay: [String: String]?
        public var payto: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Payto?
        public var pix: [String: String]?
        public var promptpay: [String: String]?
        public var radarOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.RadarOptions?
        public var revolutPay: [String: String]?
        public var samsungPay: [String: String]?
        public var satispay: [String: String]?
        public var scalapay: [String: String]?
        public var sepaDebit: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.SepaDebit?
        public var sequra: [String: String]?
        public var sofort: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Sofort?
        public var sunbit: [String: String]?
        public var swish: [String: String]?
        public var twint: [String: String]?
        public var upi: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Upi?
        public var usBankAccount: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.UsBankAccount?
        public var wechatPay: [String: String]?
        public var wero: [String: String]?
        public var zip: [String: String]?

        @inline(never)
        public init(
            type: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.TypeValue,
            acssDebit: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.AcssDebit? = nil,
            affirm: [String: String]? = nil,
            afterpayClearpay: [String: String]? = nil,
            alipay: [String: String]? = nil,
            allowRedisplay: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.AllowRedisplay? = nil,
            alma: [String: String]? = nil,
            amazonPay: [String: String]? = nil,
            auBecsDebit: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.AuBecsDebit? = nil,
            bacsDebit: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.BacsDebit? = nil,
            bancontact: [String: String]? = nil,
            billie: [String: String]? = nil,
            billingDetails: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.BillingDetails? = nil,
            bizum: [String: String]? = nil,
            blik: [String: String]? = nil,
            boleto: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Boleto? = nil,
            cashapp: [String: String]? = nil,
            crypto: [String: String]? = nil,
            customerBalance: [String: String]? = nil,
            eps: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Eps? = nil,
            fpx: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Fpx? = nil,
            giropay: [String: String]? = nil,
            grabpay: [String: String]? = nil,
            ideal: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Ideal? = nil,
            interacPresent: [String: String]? = nil,
            kakaoPay: [String: String]? = nil,
            klarna: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Klarna? = nil,
            konbini: [String: String]? = nil,
            krCard: [String: String]? = nil,
            link: [String: String]? = nil,
            mbWay: [String: String]? = nil,
            metadata: [String: String]? = nil,
            mobilepay: [String: String]? = nil,
            multibanco: [String: String]? = nil,
            naverPay: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.NaverPay? = nil,
            nzBankAccount: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.NzBankAccount? = nil,
            oxxo: [String: String]? = nil,
            p24: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.P24? = nil,
            payByBank: [String: String]? = nil,
            payco: [String: String]? = nil,
            paynow: [String: String]? = nil,
            paypal: [String: String]? = nil,
            paypay: [String: String]? = nil,
            payto: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Payto? = nil,
            pix: [String: String]? = nil,
            promptpay: [String: String]? = nil,
            radarOptions: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.RadarOptions? = nil,
            revolutPay: [String: String]? = nil,
            samsungPay: [String: String]? = nil,
            satispay: [String: String]? = nil,
            scalapay: [String: String]? = nil,
            sepaDebit: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.SepaDebit? = nil,
            sequra: [String: String]? = nil,
            sofort: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Sofort? = nil,
            sunbit: [String: String]? = nil,
            swish: [String: String]? = nil,
            twint: [String: String]? = nil,
            upi: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.Upi? = nil,
            usBankAccount: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData.UsBankAccount? = nil,
            wechatPay: [String: String]? = nil,
            wero: [String: String]? = nil,
            zip: [String: String]? = nil
        ) {
            self.type = type
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.allowRedisplay = allowRedisplay
            self.alma = alma
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.billingDetails = billingDetails
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.grabpay = grabpay
            self.ideal = ideal
            self.interacPresent = interacPresent
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mbWay = mbWay
            self.metadata = metadata
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.oxxo = oxxo
            self.p24 = p24
            self.payByBank = payByBank
            self.payco = payco
            self.paynow = paynow
            self.paypal = paypal
            self.paypay = paypay
            self.payto = payto
            self.pix = pix
            self.promptpay = promptpay
            self.radarOptions = radarOptions
            self.revolutPay = revolutPay
            self.samsungPay = samsungPay
            self.satispay = satispay
            self.scalapay = scalapay
            self.sepaDebit = sepaDebit
            self.sequra = sequra
            self.sofort = sofort
            self.sunbit = sunbit
            self.swish = swish
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
            self.wero = wero
            self.zip = zip
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var acssDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit>?
        public var affirm: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Affirm>?
        public var afterpayClearpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AfterpayClearpay>?
        public var alipay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Alipay>?
        public var alma: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Alma>?
        public var amazonPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AmazonPay>?
        public var auBecsDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AuBecsDebit>?
        public var bacsDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.BacsDebit>?
        public var bancontact: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Bancontact>?
        public var billie: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Billie>?
        public var bizum: Stripe.Change<[String: String]>?
        public var blik: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Blik>?
        public var boleto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Boleto>?
        public var card: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card>?
        public var cardPresent: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CardPresent>?
        public var cashapp: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Cashapp>?
        public var crypto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Crypto>?
        public var customerBalance: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance>?
        public var eps: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Eps>?
        public var fpx: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Fpx>?
        public var giropay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Giropay>?
        public var grabpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Grabpay>?
        public var ideal: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Ideal>?
        public var interacPresent: Stripe.Change<[String: String]>?
        public var kakaoPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.KakaoPay>?
        public var klarna: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna>?
        public var konbini: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Konbini>?
        public var krCard: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.KrCard>?
        public var link: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Link>?
        public var mbWay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.MbWay>?
        public var mobilepay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Mobilepay>?
        public var multibanco: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Multibanco>?
        public var naverPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.NaverPay>?
        public var nzBankAccount: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.NzBankAccount>?
        public var oxxo: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Oxxo>?
        public var p24: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.P24>?
        public var payByBank: Stripe.Change<[String: String]>?
        public var payco: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payco>?
        public var paynow: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Paynow>?
        public var paypal: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Paypal>?
        public var paypay: Stripe.Change<[String: String]>?
        public var payto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto>?
        public var pix: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix>?
        public var promptpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Promptpay>?
        public var revolutPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.RevolutPay>?
        public var samsungPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.SamsungPay>?
        public var satispay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Satispay>?
        public var scalapay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Scalapay>?
        public var sepaDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.SepaDebit>?
        public var sequra: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sequra>?
        public var sofort: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sofort>?
        public var sunbit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sunbit>?
        public var swish: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Swish>?
        public var twint: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Twint>?
        public var upi: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Upi>?
        public var usBankAccount: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount>?
        public var wechatPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.WechatPay>?
        public var wero: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Wero>?
        public var zip: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Zip>?

        @inline(never)
        public init(
            acssDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AcssDebit>? = nil,
            affirm: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Affirm>? = nil,
            afterpayClearpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AfterpayClearpay>? = nil,
            alipay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Alipay>? = nil,
            alma: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Alma>? = nil,
            amazonPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AmazonPay>? = nil,
            auBecsDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.AuBecsDebit>? = nil,
            bacsDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.BacsDebit>? = nil,
            bancontact: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Bancontact>? = nil,
            billie: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Billie>? = nil,
            bizum: Stripe.Change<[String: String]>? = nil,
            blik: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Blik>? = nil,
            boleto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Boleto>? = nil,
            card: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Card>? = nil,
            cardPresent: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CardPresent>? = nil,
            cashapp: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Cashapp>? = nil,
            crypto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Crypto>? = nil,
            customerBalance: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.CustomerBalance>? = nil,
            eps: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Eps>? = nil,
            fpx: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Fpx>? = nil,
            giropay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Giropay>? = nil,
            grabpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Grabpay>? = nil,
            ideal: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Ideal>? = nil,
            interacPresent: Stripe.Change<[String: String]>? = nil,
            kakaoPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.KakaoPay>? = nil,
            klarna: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Klarna>? = nil,
            konbini: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Konbini>? = nil,
            krCard: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.KrCard>? = nil,
            link: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Link>? = nil,
            mbWay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.MbWay>? = nil,
            mobilepay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Mobilepay>? = nil,
            multibanco: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Multibanco>? = nil,
            naverPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.NaverPay>? = nil,
            nzBankAccount: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.NzBankAccount>? = nil,
            oxxo: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Oxxo>? = nil,
            p24: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.P24>? = nil,
            payByBank: Stripe.Change<[String: String]>? = nil,
            payco: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payco>? = nil,
            paynow: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Paynow>? = nil,
            paypal: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Paypal>? = nil,
            paypay: Stripe.Change<[String: String]>? = nil,
            payto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Payto>? = nil,
            pix: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Pix>? = nil,
            promptpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Promptpay>? = nil,
            revolutPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.RevolutPay>? = nil,
            samsungPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.SamsungPay>? = nil,
            satispay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Satispay>? = nil,
            scalapay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Scalapay>? = nil,
            sepaDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.SepaDebit>? = nil,
            sequra: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sequra>? = nil,
            sofort: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sofort>? = nil,
            sunbit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Sunbit>? = nil,
            swish: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Swish>? = nil,
            twint: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Twint>? = nil,
            upi: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Upi>? = nil,
            usBankAccount: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.UsBankAccount>? = nil,
            wechatPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.WechatPay>? = nil,
            wero: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Wero>? = nil,
            zip: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions.Zip>? = nil
        ) {
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.alma = alma
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cardPresent = cardPresent
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.grabpay = grabpay
            self.ideal = ideal
            self.interacPresent = interacPresent
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mbWay = mbWay
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.oxxo = oxxo
            self.p24 = p24
            self.payByBank = payByBank
            self.payco = payco
            self.paynow = paynow
            self.paypal = paypal
            self.paypay = paypay
            self.payto = payto
            self.pix = pix
            self.promptpay = promptpay
            self.revolutPay = revolutPay
            self.samsungPay = samsungPay
            self.satispay = satispay
            self.scalapay = scalapay
            self.sepaDebit = sepaDebit
            self.sequra = sequra
            self.sofort = sofort
            self.sunbit = sunbit
            self.swish = swish
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
            self.wero = wero
            self.zip = zip
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    @Form(keys: .snake)
    public struct RadarOptions: Hashable, Sendable, Form.Coded {
        public var isFreeTrial: Bool?
        public var referrer: Stripe.Change<String>?
        public var session: String?

        public init(isFreeTrial: Bool? = nil, referrer: Stripe.Change<String>? = nil, session: String? = nil) {
            self.isFreeTrial = isFreeTrial
            self.referrer = referrer
            self.session = session
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Create.Shipping.Address
        public var name: String
        public var carrier: String?
        public var phone: String?
        public var trackingNumber: String?

        public init(address: StripeContracts5.PaymentIntents.Request.Create.Shipping.Address, name: String, carrier: String? = nil, phone: String? = nil, trackingNumber: String? = nil) {
            self.address = address
            self.name = name
            self.carrier = carrier
            self.phone = phone
            self.trackingNumber = trackingNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Create {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amount: Int64?
        public var description: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var paymentData: StripeContracts5.PaymentIntents.Request.Create.TransferData.PaymentData?

        public init(
            destination: String,
            amount: Int64? = nil,
            description: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            paymentData: StripeContracts5.PaymentIntents.Request.Create.TransferData.PaymentData? = nil
        ) {
            self.destination = destination
            self.amount = amount
            self.description = description
            self.metadata = metadata
            self.paymentData = paymentData
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.PaymentIntents.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.AllowedPaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions.Paypal {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case digitalGoods = "digital_goods"
        case donation
        case physicalGoods = "physical_goods"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var commodityCode: String?

        public init(commodityCode: String? = nil) {
            self.commodityCode = commodityCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CardPresent: Hashable, Sendable, Form.Coded {
        public var commodityCode: String?

        public init(commodityCode: String? = nil) {
            self.commodityCode = commodityCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var imageUrl: String?
        public var productUrl: String?
        public var reference: String?
        public var subscriptionReference: String?

        public init(imageUrl: String? = nil, productUrl: String? = nil, reference: String? = nil, subscriptionReference: String? = nil) {
            self.imageUrl = imageUrl
            self.productUrl = productUrl
            self.reference = reference
            self.subscriptionReference = subscriptionReference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var category: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category?
        public var description: String?
        public var soldBy: String?

        public init(category: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category? = nil, description: String? = nil, soldBy: String? = nil) {
            self.category = category
            self.description = description
            self.soldBy = soldBy
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var card: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions.Card?
        public var cardPresent: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions.CardPresent?
        public var klarna: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions.Klarna?
        public var paypal: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions.Paypal?

        public init(
            card: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions.Card? = nil,
            cardPresent: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions.CardPresent? = nil,
            klarna: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions.Klarna? = nil,
            paypal: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions.Paypal? = nil
        ) {
            self.card = card
            self.cardPresent = cardPresent
            self.klarna = klarna
            self.paypal = paypal
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var totalTaxAmount: Int64

        public init(totalTaxAmount: Int64) {
            self.totalTaxAmount = totalTaxAmount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.AmountDetails {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var productName: String
        public var quantity: Int64
        public var unitCost: Int64
        public var discountAmount: Int64?
        public var paymentMethodOptions: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions?
        public var productCode: String?
        public var tax: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.Tax?
        public var unitOfMeasure: String?

        public init(
            productName: String,
            quantity: Int64,
            unitCost: Int64,
            discountAmount: Int64? = nil,
            paymentMethodOptions: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.PaymentMethodOptions? = nil,
            productCode: String? = nil,
            tax: StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems.Tax? = nil,
            unitOfMeasure: String? = nil
        ) {
            self.productName = productName
            self.quantity = quantity
            self.unitCost = unitCost
            self.discountAmount = discountAmount
            self.paymentMethodOptions = paymentMethodOptions
            self.productCode = productCode
            self.tax = tax
            self.unitOfMeasure = unitOfMeasure
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.AmountDetails {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var amount: Stripe.Change<Int64>?
        public var fromPostalCode: Stripe.Change<String>?
        public var toPostalCode: Stripe.Change<String>?

        public init(amount: Stripe.Change<Int64>? = nil, fromPostalCode: Stripe.Change<String>? = nil, toPostalCode: Stripe.Change<String>? = nil) {
            self.amount = amount
            self.fromPostalCode = fromPostalCode
            self.toPostalCode = toPostalCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.AmountDetails {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var totalTaxAmount: Int64

        public init(totalTaxAmount: Int64) {
            self.totalTaxAmount = totalTaxAmount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.CaptureMethod {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.ExcludedPaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.Hooks.Inputs {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var calculation: Stripe.Change<String>

        public init(calculation: Stripe.Change<String>) {
            self.calculation = calculation
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.Hooks {
    @Form(keys: .snake)
    public struct Inputs: Hashable, Sendable, Form.Coded {
        public var tax: StripeContracts5.PaymentIntents.Request.Update.Hooks.Inputs.Tax?

        public init(tax: StripeContracts5.PaymentIntents.Request.Update.Hooks.Inputs.Tax? = nil) {
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Distance.Unit {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Distance {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case kilometers
        case miles
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Drivers {
    @Form(keys: .snake)
    public struct DateOfBirth: Hashable, Sendable, Form.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.DropOff {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Insurances.InsuranceType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Insurances {
    public enum InsuranceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case liabilitySupplement = "liability_supplement"
        case lossDamageWaiver = "loss_damage_waiver"
        case other
        case partialDamageWaiver = "partial_damage_waiver"
        case personalAccident = "personal_accident"
        case personalEffects = "personal_effects"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Pickup {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.ExtraCharges.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.ExtraCharges {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case extraMileage = "extra_mileage"
        case gas
        case gps
        case lateCharge = "late_charge"
        case oneWayDropOff = "one_way_drop_off"
        case other
        case parking
        case phone
        case regularMileage = "regular_mileage"
        case towing
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.RateUnit {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.Tax {
    @Form(keys: .snake)
    public struct TaxItems: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var rate: Int64?
        public var type: String?

        public init(amount: Int64? = nil, rate: Int64? = nil, type: String? = nil) {
            self.amount = amount
            self.rate = rate
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var corporateClientCode: String?
        public var coupon: String?
        public var maximumFreeMilesOrKilometers: Int64?

        public init(corporateClientCode: String? = nil, coupon: String? = nil, maximumFreeMilesOrKilometers: Int64? = nil) {
            self.corporateClientCode = corporateClientCode
            self.coupon = coupon
            self.maximumFreeMilesOrKilometers = maximumFreeMilesOrKilometers
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total {
    @Form(keys: .snake)
    public struct ExtraCharges: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var type: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.ExtraCharges.TypeValue

        public init(amount: Int64, type: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.ExtraCharges.TypeValue) {
            self.amount = amount
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total {
    public enum RateUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case days
        case kilometers
        case miles
        case months
        case weeks
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var taxExemptIndicator: Bool?
        public var taxItems: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.Tax.TaxItems]?

        public init(taxExemptIndicator: Bool? = nil, taxItems: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.Tax.TaxItems]? = nil) {
            self.taxExemptIndicator = taxExemptIndicator
            self.taxItems = taxItems
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Vehicle.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Vehicle.VehicleClass {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Vehicle {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cargoVan = "cargo_van"
        case compact
        case economy
        case exotic
        case exoticSuv = "exotic_suv"
        case fifteenPassengerVan = "fifteen_passenger_van"
        case fourWheelDrive = "four_wheel_drive"
        case fullSize = "full_size"
        case intermediate
        case largeSuv = "large_suv"
        case largeTruck = "large_truck"
        case luxury
        case mediumSuv = "medium_suv"
        case midsize
        case mini
        case minivan
        case miscellaneous
        case moped
        case movingVan = "moving_van"
        case premium
        case regular
        case smallMediumTruck = "small_medium_truck"
        case smallSuv = "small_suv"
        case special
        case standard
        case stretch
        case subcompact
        case taxi
        case twelveFootTruck = "twelve_foot_truck"
        case twelvePassengerVan = "twelve_passenger_van"
        case twentyFootTruck = "twenty_foot_truck"
        case twentyFourFootTruck = "twenty_four_foot_truck"
        case twentySixFootTruck = "twenty_six_foot_truck"
        case unique
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Vehicle {
    public enum VehicleClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case economy
        case firstClass = "first_class"
        case premiumEconomy = "premium_economy"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Affiliate: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var name: String?

        public init(code: String? = nil, name: String? = nil) {
            self.code = code
            self.name = name
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Distance: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var unit: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Distance.Unit

        public init(amount: Int64, unit: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Distance.Unit) {
            self.amount = amount
            self.unit = unit
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Drivers: Hashable, Sendable, Form.Coded {
        public var name: String
        public var dateOfBirth: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Drivers.DateOfBirth?
        public var driverIdentificationNumber: String?
        public var driverTaxNumber: String?

        public init(
            name: String,
            dateOfBirth: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Drivers.DateOfBirth? = nil,
            driverIdentificationNumber: String? = nil,
            driverTaxNumber: String? = nil
        ) {
            self.name = name
            self.dateOfBirth = dateOfBirth
            self.driverIdentificationNumber = driverIdentificationNumber
            self.driverTaxNumber = driverTaxNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct DropOff: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.DropOff.Address
        public var time: Int64
        public var locationName: String?

        public init(address: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.DropOff.Address, time: Int64, locationName: String? = nil) {
            self.address = address
            self.time = time
            self.locationName = locationName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Insurances: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var insuranceType: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Insurances.InsuranceType
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var insuranceCompanyName: String?

        public init(
            amount: Int64,
            insuranceType: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Insurances.InsuranceType,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            insuranceCompanyName: String? = nil
        ) {
            self.amount = amount
            self.insuranceType = insuranceType
            self.currency = currency
            self.insuranceCompanyName = insuranceCompanyName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Pickup: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Pickup.Address
        public var time: Int64
        public var locationName: String?

        public init(address: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Pickup.Address, time: Int64, locationName: String? = nil) {
            self.address = address
            self.time = time
            self.locationName = locationName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Total: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var discounts: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.Discounts?
        public var extraCharges: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.ExtraCharges]?
        public var ratePerUnit: Int64?
        public var rateUnit: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.RateUnit?
        public var tax: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.Tax?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            discounts: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.Discounts? = nil,
            extraCharges: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.ExtraCharges]? = nil,
            ratePerUnit: Int64? = nil,
            rateUnit: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.RateUnit? = nil,
            tax: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total.Tax? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.discounts = discounts
            self.extraCharges = extraCharges
            self.ratePerUnit = ratePerUnit
            self.rateUnit = rateUnit
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Vehicle: Hashable, Sendable, Form.Coded {
        public var make: String?
        public var model: String?
        public var odometer: Int64?
        public var type: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Vehicle.TypeValue?
        public var vehicleClass: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Vehicle.VehicleClass?
        public var vehicleIdentificationNumber: String?

        public init(
            make: String? = nil,
            model: String? = nil,
            odometer: Int64? = nil,
            type: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Vehicle.TypeValue? = nil,
            vehicleClass: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Vehicle.VehicleClass? = nil,
            vehicleIdentificationNumber: String? = nil
        ) {
            self.make = make
            self.model = model
            self.odometer = odometer
            self.type = type
            self.vehicleClass = vehicleClass
            self.vehicleIdentificationNumber = vehicleIdentificationNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Accommodation.AccommodationType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Accommodation {
    public enum AccommodationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case apartment
        case cabana
        case house
        case penthouse
        case room
        case standard
        case suite
        case villa
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Host.HostType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Host {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Host {
    public enum HostType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hostel
        case hotel
        case owner
        case rentalAgency = "rental_agency"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Insurances.InsuranceType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Insurances {
    public enum InsuranceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bankruptcy
        case cancelation
        case emergency
        case medical
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total.ExtraCharges.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total.ExtraCharges {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case giftShop = "gift_shop"
        case laundry
        case miniBar = "mini_bar"
        case other
        case phone
        case restaurant
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total.Tax {
    @Form(keys: .snake)
    public struct TaxItems: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var rate: Int64?
        public var type: String?

        public init(amount: Int64? = nil, rate: Int64? = nil, type: String? = nil) {
            self.amount = amount
            self.rate = rate
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var corporateClientCode: String?
        public var coupon: String?

        public init(corporateClientCode: String? = nil, coupon: String? = nil) {
            self.corporateClientCode = corporateClientCode
            self.coupon = coupon
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total {
    @Form(keys: .snake)
    public struct ExtraCharges: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var type: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total.ExtraCharges.TypeValue?

        public init(amount: Int64? = nil, type: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total.ExtraCharges.TypeValue? = nil) {
            self.amount = amount
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var taxExemptIndicator: Bool?
        public var taxItems: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total.Tax.TaxItems]?

        public init(taxExemptIndicator: Bool? = nil, taxItems: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total.Tax.TaxItems]? = nil) {
            self.taxExemptIndicator = taxExemptIndicator
            self.taxItems = taxItems
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Accommodation: Hashable, Sendable, Form.Coded {
        public var accommodationType: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Accommodation.AccommodationType?
        public var bedType: String?
        public var dailyRateAmount: Int64?
        public var nights: Int64?
        public var numberOfRooms: Int64?
        public var rateType: String?
        public var smokingIndicator: Bool?

        public init(
            accommodationType: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Accommodation.AccommodationType? = nil,
            bedType: String? = nil,
            dailyRateAmount: Int64? = nil,
            nights: Int64? = nil,
            numberOfRooms: Int64? = nil,
            rateType: String? = nil,
            smokingIndicator: Bool? = nil
        ) {
            self.accommodationType = accommodationType
            self.bedType = bedType
            self.dailyRateAmount = dailyRateAmount
            self.nights = nights
            self.numberOfRooms = numberOfRooms
            self.rateType = rateType
            self.smokingIndicator = smokingIndicator
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Affiliate: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var name: String?

        public init(code: String? = nil, name: String? = nil) {
            self.code = code
            self.name = name
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Guests: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Host: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Host.Address?
        public var countryOfDomicile: String?
        public var hostReference: String?
        public var hostType: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Host.HostType?
        public var name: String?
        public var numberOfReservations: Int64?
        public var propertyPhoneNumber: String?
        public var registeredAt: Int64?

        public init(
            address: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Host.Address? = nil,
            countryOfDomicile: String? = nil,
            hostReference: String? = nil,
            hostType: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Host.HostType? = nil,
            name: String? = nil,
            numberOfReservations: Int64? = nil,
            propertyPhoneNumber: String? = nil,
            registeredAt: Int64? = nil
        ) {
            self.address = address
            self.countryOfDomicile = countryOfDomicile
            self.hostReference = hostReference
            self.hostType = hostType
            self.name = name
            self.numberOfReservations = numberOfReservations
            self.propertyPhoneNumber = propertyPhoneNumber
            self.registeredAt = registeredAt
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Insurances: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var insuranceType: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Insurances.InsuranceType
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var insuranceCompanyName: String?

        public init(
            amount: Int64,
            insuranceType: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Insurances.InsuranceType,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            insuranceCompanyName: String? = nil
        ) {
            self.amount = amount
            self.insuranceType = insuranceType
            self.currency = currency
            self.insuranceCompanyName = insuranceCompanyName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Total: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var cashAdvances: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var discounts: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total.Discounts?
        public var extraCharges: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total.ExtraCharges]?
        public var prepaidAmount: Int64?
        public var tax: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total.Tax?

        public init(
            amount: Int64,
            cashAdvances: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            discounts: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total.Discounts? = nil,
            extraCharges: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total.ExtraCharges]? = nil,
            prepaidAmount: Int64? = nil,
            tax: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total.Tax? = nil
        ) {
            self.amount = amount
            self.cashAdvances = cashAdvances
            self.currency = currency
            self.discounts = discounts
            self.extraCharges = extraCharges
            self.prepaidAmount = prepaidAmount
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails {
    @Form(keys: .snake)
    public struct CarRentalData: Hashable, Sendable, Form.Coded {
        public var dropOff: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.DropOff
        public var pickup: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Pickup
        public var total: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total
        public var affiliate: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Affiliate?
        public var bookingNumber: String?
        public var carrierName: String?
        public var customerServicePhoneNumber: String?
        public var daysRented: Int64?
        public var distance: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Distance?
        public var drivers: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Drivers]?
        public var insurances: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Insurances]?
        public var noShowIndicator: Bool?
        public var renterName: String?
        public var vehicle: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Vehicle?

        @inline(never)
        public init(
            dropOff: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.DropOff,
            pickup: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Pickup,
            total: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Total,
            affiliate: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Affiliate? = nil,
            bookingNumber: String? = nil,
            carrierName: String? = nil,
            customerServicePhoneNumber: String? = nil,
            daysRented: Int64? = nil,
            distance: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Distance? = nil,
            drivers: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Drivers]? = nil,
            insurances: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Insurances]? = nil,
            noShowIndicator: Bool? = nil,
            renterName: String? = nil,
            vehicle: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData.Vehicle? = nil
        ) {
            self.dropOff = dropOff
            self.pickup = pickup
            self.total = total
            self.affiliate = affiliate
            self.bookingNumber = bookingNumber
            self.carrierName = carrierName
            self.customerServicePhoneNumber = customerServicePhoneNumber
            self.daysRented = daysRented
            self.distance = distance
            self.drivers = drivers
            self.insurances = insurances
            self.noShowIndicator = noShowIndicator
            self.renterName = renterName
            self.vehicle = vehicle
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentDetails {
    @Form(keys: .snake)
    public struct LodgingData: Hashable, Sendable, Form.Coded {
        public var checkinAt: Int64
        public var checkoutAt: Int64
        public var total: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total
        public var accommodation: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Accommodation?
        public var affiliate: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Affiliate?
        public var bookingNumber: String?
        public var customerServicePhoneNumber: String?
        public var fireSafetyActComplianceIndicator: Bool?
        public var guests: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Guests]?
        public var host: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Host?
        public var insurances: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Insurances]?
        public var noShowIndicator: Bool?
        public var renterIdNumber: String?
        public var renterName: String?

        public init(
            checkinAt: Int64,
            checkoutAt: Int64,
            total: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Total,
            accommodation: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Accommodation? = nil,
            affiliate: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Affiliate? = nil,
            bookingNumber: String? = nil,
            customerServicePhoneNumber: String? = nil,
            fireSafetyActComplianceIndicator: Bool? = nil,
            guests: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Guests]? = nil,
            host: StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Host? = nil,
            insurances: [StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData.Insurances]? = nil,
            noShowIndicator: Bool? = nil,
            renterIdNumber: String? = nil,
            renterName: String? = nil
        ) {
            self.checkinAt = checkinAt
            self.checkoutAt = checkoutAt
            self.total = total
            self.accommodation = accommodation
            self.affiliate = affiliate
            self.bookingNumber = bookingNumber
            self.customerServicePhoneNumber = customerServicePhoneNumber
            self.fireSafetyActComplianceIndicator = fireSafetyActComplianceIndicator
            self.guests = guests
            self.host = host
            self.insurances = insurances
            self.noShowIndicator = noShowIndicator
            self.renterIdNumber = renterIdNumber
            self.renterName = renterName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.BillingDetails {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Eps.Bank {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Eps {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case arzteUndApothekerBank = "arzte_und_apotheker_bank"
        case austrianAnadiBankAg = "austrian_anadi_bank_ag"
        case bankAustria = "bank_austria"
        case bankhausCarlSpangler = "bankhaus_carl_spangler"
        case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
        case bawagPskAg = "bawag_psk_ag"
        case bksBankAg = "bks_bank_ag"
        case brullKallmusBankAg = "brull_kallmus_bank_ag"
        case btvVierLanderBank = "btv_vier_lander_bank"
        case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
        case deutscheBankAg = "deutsche_bank_ag"
        case dolomitenbank
        case easybankAg = "easybank_ag"
        case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
        case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
        case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
        case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
        case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
        case hypoTirolBankAg = "hypo_tirol_bank_ag"
        case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
        case marchfelderBank = "marchfelder_bank"
        case oberbankAg = "oberbank_ag"
        case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
        case schoellerbankAg = "schoellerbank_ag"
        case spardaBankWien = "sparda_bank_wien"
        case volksbankGruppe = "volksbank_gruppe"
        case volkskreditbankAg = "volkskreditbank_ag"
        case vrBankBraunau = "vr_bank_braunau"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Fpx.Bank {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Fpx {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affinBank = "affin_bank"
        case agrobank
        case allianceBank = "alliance_bank"
        case ambank
        case bankIslam = "bank_islam"
        case bankMuamalat = "bank_muamalat"
        case bankOfChina = "bank_of_china"
        case bankRakyat = "bank_rakyat"
        case bnpParibas = "bnp_paribas"
        case bsn
        case cimb
        case citibank
        case deutscheBank = "deutsche_bank"
        case hongLeongBank = "hong_leong_bank"
        case hsbc
        case kfh
        case maybank2e
        case maybank2u
        case mbsbBank = "mbsb_bank"
        case ocbc
        case pbEnterprise = "pb_enterprise"
        case publicBank = "public_bank"
        case rhb
        case standardChartered = "standard_chartered"
        case uob
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Ideal.Bank {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Ideal {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abnAmro = "abn_amro"
        case adyen
        case asnBank = "asn_bank"
        case bunq
        case buut
        case finom
        case handelsbanken
        case ing
        case knab
        case mollie
        case moneyou
        case n26
        case nn
        case rabobank
        case regiobank
        case revolut
        case snsBank = "sns_bank"
        case triodosBank = "triodos_bank"
        case vanLanschot = "van_lanschot"
        case yoursafe
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Klarna {
    @Form(keys: .snake)
    public struct Dob: Hashable, Sendable, Form.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.NaverPay.Funding {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.NaverPay {
    public enum Funding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case points
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.P24.Bank {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.P24 {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aliorBank = "alior_bank"
        case bankMillennium = "bank_millennium"
        case bankNowyBfgSa = "bank_nowy_bfg_sa"
        case bankPekaoSa = "bank_pekao_sa"
        case bankiSpbdzielcze = "banki_spbdzielcze"
        case blik
        case bnpParibas = "bnp_paribas"
        case boz
        case citiHandlowy = "citi_handlowy"
        case creditAgricole = "credit_agricole"
        case envelobank
        case etransferPocztowy24 = "etransfer_pocztowy24"
        case getinBank = "getin_bank"
        case ideabank
        case ing
        case inteligo
        case mbankMtransfer = "mbank_mtransfer"
        case nestPrzelew = "nest_przelew"
        case noblePay = "noble_pay"
        case pbacZIpko = "pbac_z_ipko"
        case plusBank = "plus_bank"
        case santanderPrzelew24 = "santander_przelew24"
        case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
        case toyotaBank = "toyota_bank"
        case velobank
        case volkswagenBank = "volkswagen_bank"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Sofort.Country {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Sofort {
    public enum Country: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case at = "AT"
        case be = "BE"
        case de = "DE"
        case es = "ES"
        case it = "IT"
        case nl = "NL"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Upi.MandateOptions.AmountType? = nil,
            description: String? = nil,
            endDate: Int64? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.UsBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.UsBankAccount.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.UsBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.UsBankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var institutionNumber: String
        public var transitNumber: String

        public init(accountNumber: String, institutionNumber: String, transitNumber: String) {
            self.accountNumber = accountNumber
            self.institutionNumber = institutionNumber
            self.transitNumber = transitNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct AuBecsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bsbNumber: String

        public init(accountNumber: String, bsbNumber: String) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var sortCode: String?

        public init(accountNumber: String? = nil, sortCode: String? = nil) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.BillingDetails.Address>?
        public var email: Stripe.Change<String>?
        public var name: Stripe.Change<String>?
        public var phone: Stripe.Change<String>?
        public var taxId: String?

        public init(
            address: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.BillingDetails.Address>? = nil,
            email: Stripe.Change<String>? = nil,
            name: Stripe.Change<String>? = nil,
            phone: Stripe.Change<String>? = nil,
            taxId: String? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
            self.taxId = taxId
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var taxId: String

        public init(taxId: String) {
            self.taxId = taxId
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Eps.Bank?

        public init(bank: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Eps.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Fpx.Bank

        public init(bank: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Fpx.Bank) {
            self.bank = bank
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Ideal.Bank?

        public init(bank: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Ideal.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var dob: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Klarna.Dob?

        public init(dob: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Klarna.Dob? = nil) {
            self.dob = dob
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var funding: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.NaverPay.Funding?

        public init(funding: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.NaverPay.Funding? = nil) {
            self.funding = funding
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct NzBankAccount: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bankCode: String
        public var branchCode: String
        public var suffix: String
        public var accountHolderName: String?
        public var reference: String?

        public init(accountNumber: String, bankCode: String, branchCode: String, suffix: String, accountHolderName: String? = nil, reference: String? = nil) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.branchCode = branchCode
            self.suffix = suffix
            self.accountHolderName = accountHolderName
            self.reference = reference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.P24.Bank?

        public init(bank: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.P24.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var bsbNumber: String?
        public var payId: String?

        public init(accountNumber: String? = nil, bsbNumber: String? = nil, payId: String? = nil) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
            self.payId = payId
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct RadarOptions: Hashable, Sendable, Form.Coded {
        public var session: String?

        public init(session: String? = nil) {
            self.session = session
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var iban: String

        public init(iban: String) {
            self.iban = iban
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var country: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Sofort.Country

        public init(country: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Sofort.Country) {
            self.country = country
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case cashapp
        case crypto
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case link
        case mbWay = "mb_way"
        case mobilepay
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case oxxo
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Upi.MandateOptions?

        public init(mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Upi.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var accountHolderType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.UsBankAccount.AccountHolderType?
        public var accountNumber: String?
        public var accountType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.UsBankAccount.AccountType?
        public var financialConnectionsAccount: String?
        public var routingNumber: String?
        public var token: String?

        public init(
            accountHolderType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.UsBankAccount.AccountHolderType? = nil,
            accountNumber: String? = nil,
            accountType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.UsBankAccount.AccountType? = nil,
            financialConnectionsAccount: String? = nil,
            routingNumber: String? = nil,
            token: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.financialConnectionsAccount = financialConnectionsAccount
            self.routingNumber = routingNumber
            self.token = token
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case combined
        case interval
        case sporadic
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum TransactionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case personal
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var customMandateUrl: Stripe.Change<String>?
        public var intervalDescription: String?
        public var paymentSchedule: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule?
        public var transactionType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType?

        public init(
            customMandateUrl: Stripe.Change<String>? = nil,
            intervalDescription: String? = nil,
            paymentSchedule: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule? = nil,
            transactionType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType? = nil
        ) {
            self.customMandateUrl = customMandateUrl
            self.intervalDescription = intervalDescription
            self.paymentSchedule = paymentSchedule
            self.transactionType = transactionType
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Alipay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Alipay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AmazonPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AmazonPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AuBecsDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AuBecsDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.BacsDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.BacsDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.BacsDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Bancontact.PreferredLanguage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Bancontact.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Bancontact {
    public enum PreferredLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case de
        case en
        case fr
        case nl
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Bancontact {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Billie.CompanyDetails {
    @Form(keys: .snake)
    public struct RegisteredAddress: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Billie.CompanyDetails {
    public enum RegistrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chEin = "ch_ein"
        case deHrb = "de_hrb"
        case dkCvr = "dk_cvr"
        case esCif = "es_cif"
        case fiTunnus = "fi_tunnus"
        case frSiren = "fr_siren"
        case frSiret = "fr_siret"
        case itRea = "it_rea"
        case nlKvk = "nl_kvk"
        case noOrgNumber = "no_org_number"
        case noPno = "no_pno"
        case seOrgNumber = "se_org_number"
        case sePno = "se_pno"
        case ukCrn = "uk_crn"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Billie {
    @Form(keys: .snake)
    public struct CompanyDetails: Hashable, Sendable, Form.Coded {
        public var registeredAddress: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>?
        public var registeredName: String?
        public var registrationNumber: String?
        public var registrationType: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>?
        public var vat: String?

        public init(
            registeredAddress: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>? = nil,
            registeredName: String? = nil,
            registrationNumber: String? = nil,
            registrationType: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>? = nil,
            vat: String? = nil
        ) {
            self.registeredAddress = registeredAddress
            self.registeredName = registeredName
            self.registrationNumber = registrationNumber
            self.registrationType = registrationType
            self.vat = vat
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Blik.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Blik {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Blik {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Boleto.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Boleto {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.Installments.Plan.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.Installments.Plan {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bonus
        case fixedCount = "fixed_count"
        case revolving
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.Installments {
    @Form(keys: .snake)
    public struct Plan: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.Installments.Plan.TypeValue
        public var count: Int64?
        public var interval: String?

        public init(type: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.Installments.Plan.TypeValue, count: Int64? = nil, interval: String? = nil) {
            self.type = type
            self.count = count
            self.interval = interval
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case sporadic
        case week
        case year
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.Network {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestExtendedAuthorization {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestIncrementalAuthorization {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestMulticapture {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestOvercapture {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestThreeDSecure {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.SetupCredentialUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.StoredCredentialUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.ExemptionIndicator {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires {
    public enum CbAvalgo: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
        case _2 = "2"
        case _3 = "3"
        case _4 = "4"
        case a = "A"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions {
    @Form(keys: .snake)
    public struct CartesBancaires: Hashable, Sendable, Form.Coded {
        public var cbAvalgo: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo
        public var cbExemption: String?
        public var cbScore: Int64?

        public init(
            cbAvalgo: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo,
            cbExemption: String? = nil,
            cbScore: Int64? = nil
        ) {
            self.cbAvalgo = cbAvalgo
            self.cbExemption = cbExemption
            self.cbScore = cbScore
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.Version {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure {
    public enum AresTransStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a = "A"
        case c = "C"
        case i = "I"
        case n = "N"
        case r = "R"
        case u = "U"
        case y = "Y"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure {
    public enum ElectronicCommerceIndicator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _01 = "01"
        case _02 = "02"
        case _05 = "05"
        case _06 = "06"
        case _07 = "07"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure {
    public enum ExemptionIndicator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lowRisk = "low_risk"
        case none
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure {
    @Form(keys: .snake)
    public struct NetworkOptions: Hashable, Sendable, Form.Coded {
        public var cartesBancaires: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires?

        public init(cartesBancaires: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires? = nil) {
            self.cartesBancaires = cartesBancaires
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure {
    public enum Version: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _102 = "1.0.2"
        case _210 = "2.1.0"
        case _220 = "2.2.0"
        case _230 = "2.3.0"
        case _231 = "2.3.1"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct Installments: Hashable, Sendable, Form.Coded {
        public var enabled: Bool?
        public var plan: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.Installments.Plan>?

        public init(enabled: Bool? = nil, plan: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.Installments.Plan>? = nil) {
            self.enabled = enabled
            self.plan = plan
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var amountType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions.AmountType
        public var interval: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions.Interval
        public var reference: String
        public var startDate: Int64
        public var description: String?
        public var endDate: Int64?
        public var intervalCount: Int64?
        public var supportedTypes: [String]?

        public init(
            amount: Int64,
            amountType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions.AmountType,
            interval: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions.Interval,
            reference: String,
            startDate: Int64,
            description: String? = nil,
            endDate: Int64? = nil,
            intervalCount: Int64? = nil,
            supportedTypes: [String]? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.interval = interval
            self.reference = reference
            self.startDate = startDate
            self.description = description
            self.endDate = endDate
            self.intervalCount = intervalCount
            self.supportedTypes = supportedTypes
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case amex
        case cartesBancaires = "cartes_bancaires"
        case diners
        case discover
        case eftposAu = "eftpos_au"
        case girocard
        case interac
        case jcb
        case link
        case mastercard
        case unionpay
        case unknown
        case visa
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card {
    public enum RequestExtendedAuthorization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card {
    public enum RequestIncrementalAuthorization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card {
    public enum RequestMulticapture: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card {
    public enum RequestOvercapture: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card {
    public enum RequestThreeDSecure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case automatic
        case challenge
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card {
    public enum SetupCredentialUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card {
    public enum StoredCredentialUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct ThreeDSecure: Hashable, Sendable, Form.Coded {
        public var cryptogram: String
        public var transactionId: String
        public var version: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.Version
        public var aresTransStatus: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus?
        public var electronicCommerceIndicator: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator?
        public var exemptionIndicator: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.ExemptionIndicator?
        public var networkOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions?
        public var requestorChallengeIndicator: String?

        public init(
            cryptogram: String,
            transactionId: String,
            version: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.Version,
            aresTransStatus: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus? = nil,
            electronicCommerceIndicator: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator? = nil,
            exemptionIndicator: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.ExemptionIndicator? = nil,
            networkOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions? = nil,
            requestorChallengeIndicator: String? = nil
        ) {
            self.cryptogram = cryptogram
            self.transactionId = transactionId
            self.version = version
            self.aresTransStatus = aresTransStatus
            self.electronicCommerceIndicator = electronicCommerceIndicator
            self.exemptionIndicator = exemptionIndicator
            self.networkOptions = networkOptions
            self.requestorChallengeIndicator = requestorChallengeIndicator
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CardPresent.CaptureMethod {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CardPresent.Routing.RequestedPriority {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CardPresent.Routing {
    public enum RequestedPriority: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case domestic
        case international
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CardPresent {
    public enum CaptureMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case manual
        case manualPreferred = "manual_preferred"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CardPresent {
    @Form(keys: .snake)
    public struct Routing: Hashable, Sendable, Form.Coded {
        public var requestedPriority: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CardPresent.Routing.RequestedPriority?

        public init(requestedPriority: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CardPresent.Routing.RequestedPriority? = nil) {
            self.requestedPriority = requestedPriority
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Cashapp.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Cashapp {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance.BankTransfer.RequestedAddressTypes {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance.BankTransfer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance.BankTransfer {
    @Form(keys: .snake)
    public struct EuBankTransfer: Hashable, Sendable, Form.Coded {
        public var country: String

        public init(country: String) {
            self.country = country
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance.BankTransfer {
    public enum RequestedAddressTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aba
        case iban
        case sepa
        case sortCode = "sort_code"
        case spei
        case swift
        case zengin
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance.BankTransfer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case euBankTransfer = "eu_bank_transfer"
        case gbBankTransfer = "gb_bank_transfer"
        case jpBankTransfer = "jp_bank_transfer"
        case mxBankTransfer = "mx_bank_transfer"
        case usBankTransfer = "us_bank_transfer"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance {
    @Form(keys: .snake)
    public struct BankTransfer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance.BankTransfer.TypeValue
        public var euBankTransfer: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer?
        public var requestedAddressTypes: [StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance.BankTransfer.RequestedAddressTypes]?

        public init(
            type: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance.BankTransfer.TypeValue,
            euBankTransfer: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer? = nil,
            requestedAddressTypes: [StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance.BankTransfer.RequestedAddressTypes]? = nil
        ) {
            self.type = type
            self.euBankTransfer = euBankTransfer
            self.requestedAddressTypes = requestedAddressTypes
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Ideal.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Ideal {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.KakaoPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.KakaoPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.OnDemand {
    public enum PurchaseInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.PreferredLocale {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions {
    @Form(keys: .snake)
    public struct NextBilling: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var date: String

        public init(amount: Int64, date: String) {
            self.amount = amount
            self.date = date
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna {
    @Form(keys: .snake)
    public struct OnDemand: Hashable, Sendable, Form.Coded {
        public var averageAmount: Int64?
        public var maximumAmount: Int64?
        public var minimumAmount: Int64?
        public var purchaseInterval: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval?
        public var purchaseIntervalCount: Int64?

        public init(
            averageAmount: Int64? = nil,
            maximumAmount: Int64? = nil,
            minimumAmount: Int64? = nil,
            purchaseInterval: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval? = nil,
            purchaseIntervalCount: Int64? = nil
        ) {
            self.averageAmount = averageAmount
            self.maximumAmount = maximumAmount
            self.minimumAmount = minimumAmount
            self.purchaseInterval = purchaseInterval
            self.purchaseIntervalCount = purchaseIntervalCount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna {
    public enum PreferredLocale: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case csCz = "cs-CZ"
        case daDk = "da-DK"
        case deAt = "de-AT"
        case deCh = "de-CH"
        case deDe = "de-DE"
        case elGr = "el-GR"
        case enAt = "en-AT"
        case enAu = "en-AU"
        case enBe = "en-BE"
        case enCa = "en-CA"
        case enCh = "en-CH"
        case enCz = "en-CZ"
        case enDe = "en-DE"
        case enDk = "en-DK"
        case enEs = "en-ES"
        case enFi = "en-FI"
        case enFr = "en-FR"
        case enGb = "en-GB"
        case enGr = "en-GR"
        case enIe = "en-IE"
        case enIt = "en-IT"
        case enNl = "en-NL"
        case enNo = "en-NO"
        case enNz = "en-NZ"
        case enPl = "en-PL"
        case enPt = "en-PT"
        case enRo = "en-RO"
        case enSe = "en-SE"
        case enUs = "en-US"
        case esEs = "es-ES"
        case esUs = "es-US"
        case fiFi = "fi-FI"
        case frBe = "fr-BE"
        case frCa = "fr-CA"
        case frCh = "fr-CH"
        case frFr = "fr-FR"
        case itCh = "it-CH"
        case itIt = "it-IT"
        case nbNo = "nb-NO"
        case nlBe = "nl-BE"
        case nlNl = "nl-NL"
        case plPl = "pl-PL"
        case ptPt = "pt-PT"
        case roRo = "ro-RO"
        case svFi = "sv-FI"
        case svSe = "sv-SE"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna {
    @Form(keys: .snake)
    public struct Subscriptions: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions.Interval
        public var reference: String
        public var intervalCount: Int64?
        public var name: String?
        public var nextBilling: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions.NextBilling?

        public init(
            interval: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions.Interval,
            reference: String,
            intervalCount: Int64? = nil,
            name: String? = nil,
            nextBilling: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions.NextBilling? = nil
        ) {
            self.interval = interval
            self.reference = reference
            self.intervalCount = intervalCount
            self.name = name
            self.nextBilling = nextBilling
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.KrCard.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.KrCard {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Link.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Link {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.NaverPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.NaverPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.NzBankAccount.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.NzBankAccount {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Paypal.PreferredLocale {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Paypal.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Paypal {
    public enum PreferredLocale: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case csCz = "cs-CZ"
        case daDk = "da-DK"
        case deAt = "de-AT"
        case deDe = "de-DE"
        case deLu = "de-LU"
        case elGr = "el-GR"
        case enGb = "en-GB"
        case enUs = "en-US"
        case esEs = "es-ES"
        case fiFi = "fi-FI"
        case frBe = "fr-BE"
        case frFr = "fr-FR"
        case frLu = "fr-LU"
        case huHu = "hu-HU"
        case itIt = "it-IT"
        case nlBe = "nl-BE"
        case nlNl = "nl-NL"
        case plPl = "pl-PL"
        case ptPt = "pt-PT"
        case skSk = "sk-SK"
        case svSe = "sv-SE"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Paypal {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adhoc
        case annual
        case daily
        case fortnightly
        case monthly
        case quarterly
        case semiAnnual = "semi_annual"
        case weekly
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions {
    public enum Purpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dependantSupport = "dependant_support"
        case government
        case loan
        case mortgage
        case other
        case pension
        case personal
        case retail
        case salary
        case tax
        case utility
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Stripe.Change<Int64>?
        public var amountType: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.AmountType>?
        public var endDate: Stripe.Change<String>?
        public var paymentSchedule: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>?
        public var paymentsPerPeriod: Stripe.Change<Int64>?
        public var purpose: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.Purpose>?

        public init(
            amount: Stripe.Change<Int64>? = nil,
            amountType: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.AmountType>? = nil,
            endDate: Stripe.Change<String>? = nil,
            paymentSchedule: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>? = nil,
            paymentsPerPeriod: Stripe.Change<Int64>? = nil,
            purpose: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions.Purpose>? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
            self.paymentsPerPeriod = paymentsPerPeriod
            self.purpose = purpose
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case halfyearly
        case monthly
        case quarterly
        case weekly
        case yearly
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountIncludesIof: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof?
        public var amountType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.AmountType?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var endDate: String?
        public var paymentSchedule: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule?
        public var reference: String?
        public var startDate: String?

        public init(
            amount: Int64? = nil,
            amountIncludesIof: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof? = nil,
            amountType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.AmountType? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            endDate: String? = nil,
            paymentSchedule: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule? = nil,
            reference: String? = nil,
            startDate: String? = nil
        ) {
            self.amount = amount
            self.amountIncludesIof = amountIncludesIof
            self.amountType = amountType
            self.currency = currency
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
            self.reference = reference
            self.startDate = startDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.RevolutPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.RevolutPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Satispay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Satispay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.SepaDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.SepaDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.SepaDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sofort.PreferredLanguage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sofort.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sofort {
    public enum PreferredLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case de
        case en
        case es
        case fr
        case it
        case nl
        case pl
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sofort {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Twint.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Twint {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Upi.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Upi.MandateOptions.AmountType? = nil,
            description: String? = nil,
            endDate: Int64? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Upi {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters {
    public enum AccountSubcategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    @Form(keys: .snake)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var accountSubcategories: [StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]?

        public init(accountSubcategories: [StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]? = nil) {
            self.accountSubcategories = accountSubcategories
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Permissions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod = "payment_method"
        case transactions
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Prefetch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case transactions
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.Networks.Requested {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.Networks {
    public enum Requested: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
        case usDomesticWire = "us_domestic_wire"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.TransactionPurpose {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct FinancialConnections: Hashable, Sendable, Form.Coded {
        public var filters: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters?
        public var permissions: [StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]?
        public var prefetch: [StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]?
        public var returnUrl: String?

        public init(
            filters: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters? = nil,
            permissions: [StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]? = nil,
            prefetch: [StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]? = nil,
            returnUrl: String? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var collectionMethod: String?

        public init(collectionMethod: String? = nil) {
            self.collectionMethod = collectionMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct Networks: Hashable, Sendable, Form.Coded {
        public var requested: [StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.Networks.Requested]?

        public init(requested: [StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.Networks.Requested]? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount {
    public enum TransactionPurpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case goods
        case other
        case services
        case unspecified
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.WechatPay.Client {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.WechatPay {
    public enum Client: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case android
        case ios
        case web
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.SetupFutureUsage>?
        public var targetDate: String?
        public var verificationMethod: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.VerificationMethod?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.SetupFutureUsage>? = nil,
            targetDate: String? = nil,
            verificationMethod: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit.VerificationMethod? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Affirm: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var preferredLocale: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, preferredLocale: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.preferredLocale = preferredLocale
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AfterpayClearpay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var reference: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, reference: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.reference = reference
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Alipay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Alipay.SetupFutureUsage>?

        public init(setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Alipay.SetupFutureUsage>? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Alma: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AmazonPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AmazonPay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AmazonPay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AuBecsDebit: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AuBecsDebit.SetupFutureUsage>?
        public var targetDate: String?

        public init(setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AuBecsDebit.SetupFutureUsage>? = nil, targetDate: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.BacsDebit.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.BacsDebit.SetupFutureUsage>?
        public var targetDate: String?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.BacsDebit.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.BacsDebit.SetupFutureUsage>? = nil,
            targetDate: String? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Bancontact: Hashable, Sendable, Form.Coded {
        public var preferredLanguage: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Bancontact.PreferredLanguage?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Bancontact.SetupFutureUsage>?

        public init(
            preferredLanguage: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Bancontact.PreferredLanguage? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Bancontact.SetupFutureUsage>? = nil
        ) {
            self.preferredLanguage = preferredLanguage
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Billie: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var companyDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Billie.CompanyDetails>?
        public var reference: String?

        public init(
            captureMethod: String? = nil,
            companyDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Billie.CompanyDetails>? = nil,
            reference: String? = nil
        ) {
            self.captureMethod = captureMethod
            self.companyDetails = companyDetails
            self.reference = reference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Blik: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Blik.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Blik.SetupFutureUsage>?

        public init(
            code: String? = nil,
            mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Blik.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Blik.SetupFutureUsage>? = nil
        ) {
            self.code = code
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var expiresAfterDays: Int64?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Boleto.SetupFutureUsage>?

        public init(expiresAfterDays: Int64? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Boleto.SetupFutureUsage>? = nil) {
            self.expiresAfterDays = expiresAfterDays
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var cvcToken: String?
        public var installments: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.Installments?
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions?
        public var network: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.Network?
        public var requestExtendedAuthorization: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestExtendedAuthorization?
        public var requestIncrementalAuthorization: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestIncrementalAuthorization?
        public var requestMulticapture: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestMulticapture?
        public var requestOvercapture: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestOvercapture?
        public var requestThreeDSecure: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestThreeDSecure?
        public var requireCvcRecollection: Bool?
        public var setupCredentialUsage: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.SetupCredentialUsage?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.SetupFutureUsage>?
        public var statementDescriptorSuffixKana: Stripe.Change<String>?
        public var statementDescriptorSuffixKanji: Stripe.Change<String>?
        public var storedCredentialUsage: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.StoredCredentialUsage?
        public var threeDSecure: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure?

        @inline(never)
        public init(
            captureMethod: String? = nil,
            cvcToken: String? = nil,
            installments: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.Installments? = nil,
            mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.MandateOptions? = nil,
            network: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.Network? = nil,
            requestExtendedAuthorization: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestExtendedAuthorization? = nil,
            requestIncrementalAuthorization: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestIncrementalAuthorization? = nil,
            requestMulticapture: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestMulticapture? = nil,
            requestOvercapture: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestOvercapture? = nil,
            requestThreeDSecure: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.RequestThreeDSecure? = nil,
            requireCvcRecollection: Bool? = nil,
            setupCredentialUsage: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.SetupCredentialUsage? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.SetupFutureUsage>? = nil,
            statementDescriptorSuffixKana: Stripe.Change<String>? = nil,
            statementDescriptorSuffixKanji: Stripe.Change<String>? = nil,
            storedCredentialUsage: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.StoredCredentialUsage? = nil,
            threeDSecure: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card.ThreeDSecure? = nil
        ) {
            self.captureMethod = captureMethod
            self.cvcToken = cvcToken
            self.installments = installments
            self.mandateOptions = mandateOptions
            self.network = network
            self.requestExtendedAuthorization = requestExtendedAuthorization
            self.requestIncrementalAuthorization = requestIncrementalAuthorization
            self.requestMulticapture = requestMulticapture
            self.requestOvercapture = requestOvercapture
            self.requestThreeDSecure = requestThreeDSecure
            self.requireCvcRecollection = requireCvcRecollection
            self.setupCredentialUsage = setupCredentialUsage
            self.setupFutureUsage = setupFutureUsage
            self.statementDescriptorSuffixKana = statementDescriptorSuffixKana
            self.statementDescriptorSuffixKanji = statementDescriptorSuffixKanji
            self.storedCredentialUsage = storedCredentialUsage
            self.threeDSecure = threeDSecure
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CardPresent: Hashable, Sendable, Form.Coded {
        public var captureMethod: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CardPresent.CaptureMethod?
        public var requestExtendedAuthorization: Bool?
        public var requestIncrementalAuthorizationSupport: Bool?
        public var routing: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CardPresent.Routing?

        public init(
            captureMethod: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CardPresent.CaptureMethod? = nil,
            requestExtendedAuthorization: Bool? = nil,
            requestIncrementalAuthorizationSupport: Bool? = nil,
            routing: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CardPresent.Routing? = nil
        ) {
            self.captureMethod = captureMethod
            self.requestExtendedAuthorization = requestExtendedAuthorization
            self.requestIncrementalAuthorizationSupport = requestIncrementalAuthorizationSupport
            self.routing = routing
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Cashapp: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Cashapp.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Cashapp.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Crypto: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CustomerBalance: Hashable, Sendable, Form.Coded {
        public var bankTransfer: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance.BankTransfer?
        public var fundingType: String?
        public var setupFutureUsage: String?

        public init(
            bankTransfer: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance.BankTransfer? = nil,
            fundingType: String? = nil,
            setupFutureUsage: String? = nil
        ) {
            self.bankTransfer = bankTransfer
            self.fundingType = fundingType
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Giropay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Grabpay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Ideal.SetupFutureUsage>?

        public init(setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Ideal.SetupFutureUsage>? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct KakaoPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.KakaoPay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.KakaoPay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var onDemand: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.OnDemand?
        public var preferredLocale: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.PreferredLocale?
        public var setupFutureUsage: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.SetupFutureUsage?
        public var subscriptions: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions]>?

        public init(
            captureMethod: String? = nil,
            onDemand: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.OnDemand? = nil,
            preferredLocale: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.PreferredLocale? = nil,
            setupFutureUsage: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.SetupFutureUsage? = nil,
            subscriptions: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna.Subscriptions]>? = nil
        ) {
            self.captureMethod = captureMethod
            self.onDemand = onDemand
            self.preferredLocale = preferredLocale
            self.setupFutureUsage = setupFutureUsage
            self.subscriptions = subscriptions
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Konbini: Hashable, Sendable, Form.Coded {
        public var confirmationNumber: Stripe.Change<String>?
        public var expiresAfterDays: Stripe.Change<Int64>?
        public var expiresAt: Stripe.Change<Int64>?
        public var productDescription: Stripe.Change<String>?
        public var setupFutureUsage: String?

        public init(
            confirmationNumber: Stripe.Change<String>? = nil,
            expiresAfterDays: Stripe.Change<Int64>? = nil,
            expiresAt: Stripe.Change<Int64>? = nil,
            productDescription: Stripe.Change<String>? = nil,
            setupFutureUsage: String? = nil
        ) {
            self.confirmationNumber = confirmationNumber
            self.expiresAfterDays = expiresAfterDays
            self.expiresAt = expiresAt
            self.productDescription = productDescription
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct KrCard: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.KrCard.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.KrCard.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Link: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Link.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Link.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct MbWay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Mobilepay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Multibanco: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.NaverPay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.NaverPay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct NzBankAccount: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.NzBankAccount.SetupFutureUsage>?
        public var targetDate: String?

        public init(setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.NzBankAccount.SetupFutureUsage>? = nil, targetDate: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Oxxo: Hashable, Sendable, Form.Coded {
        public var expiresAfterDays: Int64?
        public var setupFutureUsage: String?

        public init(expiresAfterDays: Int64? = nil, setupFutureUsage: String? = nil) {
            self.expiresAfterDays = expiresAfterDays
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?
        public var tosShownAndAccepted: Bool?

        public init(setupFutureUsage: String? = nil, tosShownAndAccepted: Bool? = nil) {
            self.setupFutureUsage = setupFutureUsage
            self.tosShownAndAccepted = tosShownAndAccepted
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payco: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paynow: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var preferredLocale: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Paypal.PreferredLocale?
        public var reference: String?
        public var riskCorrelationId: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Paypal.SetupFutureUsage>?

        public init(
            captureMethod: String? = nil,
            preferredLocale: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Paypal.PreferredLocale? = nil,
            reference: String? = nil,
            riskCorrelationId: String? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Paypal.SetupFutureUsage>? = nil
        ) {
            self.captureMethod = captureMethod
            self.preferredLocale = preferredLocale
            self.reference = reference
            self.riskCorrelationId = riskCorrelationId
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.SetupFutureUsage>?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto.SetupFutureUsage>? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Pix: Hashable, Sendable, Form.Coded {
        public var amountIncludesIof: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.AmountIncludesIof?
        public var expiresAfterSeconds: Int64?
        public var expiresAt: Int64?
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions?
        public var setupFutureUsage: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.SetupFutureUsage?

        public init(
            amountIncludesIof: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.AmountIncludesIof? = nil,
            expiresAfterSeconds: Int64? = nil,
            expiresAt: Int64? = nil,
            mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.MandateOptions? = nil,
            setupFutureUsage: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix.SetupFutureUsage? = nil
        ) {
            self.amountIncludesIof = amountIncludesIof
            self.expiresAfterSeconds = expiresAfterSeconds
            self.expiresAt = expiresAt
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Promptpay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct RevolutPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.RevolutPay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.RevolutPay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct SamsungPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Satispay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Satispay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Satispay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Scalapay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.SepaDebit.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.SepaDebit.SetupFutureUsage>?
        public var targetDate: String?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.SepaDebit.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.SepaDebit.SetupFutureUsage>? = nil,
            targetDate: String? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Sequra: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var preferredLanguage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sofort.PreferredLanguage>?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sofort.SetupFutureUsage>?

        public init(
            preferredLanguage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sofort.PreferredLanguage>? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sofort.SetupFutureUsage>? = nil
        ) {
            self.preferredLanguage = preferredLanguage
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Sunbit: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Swish: Hashable, Sendable, Form.Coded {
        public var reference: Stripe.Change<String>?
        public var setupFutureUsage: String?

        public init(reference: Stripe.Change<String>? = nil, setupFutureUsage: String? = nil) {
            self.reference = reference
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Twint: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Twint.SetupFutureUsage?

        public init(setupFutureUsage: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Twint.SetupFutureUsage? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Upi.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Upi.SetupFutureUsage>?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Upi.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Upi.SetupFutureUsage>? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var financialConnections: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections?
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.MandateOptions?
        public var networks: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.Networks?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.SetupFutureUsage>?
        public var targetDate: String?
        public var transactionPurpose: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.TransactionPurpose>?
        public var verificationMethod: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.VerificationMethod?

        public init(
            financialConnections: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.FinancialConnections? = nil,
            mandateOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.MandateOptions? = nil,
            networks: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.Networks? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.SetupFutureUsage>? = nil,
            targetDate: String? = nil,
            transactionPurpose: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.TransactionPurpose>? = nil,
            verificationMethod: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.mandateOptions = mandateOptions
            self.networks = networks
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
            self.transactionPurpose = transactionPurpose
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct WechatPay: Hashable, Sendable, Form.Coded {
        public var appId: String?
        public var client: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.WechatPay.Client?
        public var setupFutureUsage: String?

        public init(appId: String? = nil, client: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.WechatPay.Client? = nil, setupFutureUsage: String? = nil) {
            self.appId = appId
            self.client = client
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Wero: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Zip: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Update.Shipping {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update.TransferData {
    @Form(keys: .snake)
    public struct PaymentData: Hashable, Sendable, Form.Coded {
        public var description: String?
        public var metadata: Stripe.Change<[String: String]>?

        public init(description: String? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.description = description
            self.metadata = metadata
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update {
    public enum AllowedPaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case bokuPromptpay = "boku_promptpay"
        case boleto
        case capchasePay = "capchase_pay"
        case card
        case cardPresent = "card_present"
        case cashapp
        case checkScan = "check_scan"
        case clickToPay = "click_to_pay"
        case crypto
        case customerBalance = "customer_balance"
        case demoPay = "demo_pay"
        case duitnow
        case dummyAuthPush = "dummy_auth_push"
        case dummyPassthroughCard = "dummy_passthrough_card"
        case edenred
        case eps
        case fpx
        case gcash
        case getbalance
        case giftCard = "gift_card"
        case giropay
        case gopay
        case grabpay
        case idBankTransfer = "id_bank_transfer"
        case ideal
        case interacPresent = "interac_present"
        case kakaoPay = "kakao_pay"
        case klarna
        case knet
        case konbini
        case krCard = "kr_card"
        case krMarket = "kr_market"
        case kriya
        case link
        case mbWay = "mb_way"
        case mobilepay
        case momo
        case mondu
        case multibanco
        case naverPay = "naver_pay"
        case netbanking
        case ngBank = "ng_bank"
        case ngBankTransfer = "ng_bank_transfer"
        case ngCard = "ng_card"
        case ngMarket = "ng_market"
        case ngUssd = "ng_ussd"
        case ngWallet = "ng_wallet"
        case nzBankAccount = "nz_bank_account"
        case octopus
        case oxxo
        case p24
        case paperCheck = "paper_check"
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case qris
        case rechnung
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case shopPay = "shop_pay"
        case shopeepay
        case sofort
        case southKoreaMarket = "south_korea_market"
        case stripeBalance = "stripe_balance"
        case sunbit
        case swish
        case tamara
        case testPay = "test_pay"
        case touchNGo = "touch_n_go"
        case truemoney
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case usCashVoucher = "us_cash_voucher"
        case vipps
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts5.PaymentIntents.Request.Update {
    @Form(keys: .snake)
    public struct AmountDetails: Hashable, Sendable, Form.Coded {
        public var discountAmount: Stripe.Change<Int64>?
        public var enforceArithmeticValidation: Bool?
        public var lineItems: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems]>?
        public var shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.AmountDetails.Shipping>?
        public var tax: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.AmountDetails.Tax>?

        public init(
            discountAmount: Stripe.Change<Int64>? = nil,
            enforceArithmeticValidation: Bool? = nil,
            lineItems: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Update.AmountDetails.LineItems]>? = nil,
            shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.AmountDetails.Shipping>? = nil,
            tax: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.AmountDetails.Tax>? = nil
        ) {
            self.discountAmount = discountAmount
            self.enforceArithmeticValidation = enforceArithmeticValidation
            self.lineItems = lineItems
            self.shipping = shipping
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update {
    public enum CaptureMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case automaticAsync = "automatic_async"
        case manual
    }
}

extension StripeContracts5.PaymentIntents.Request.Update {
    public enum ExcludedPaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case mbWay = "mb_way"
        case mobilepay
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case oxxo
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts5.PaymentIntents.Request.Update {
    @Form(keys: .snake)
    public struct Hooks: Hashable, Sendable, Form.Coded {
        public var inputs: StripeContracts5.PaymentIntents.Request.Update.Hooks.Inputs?

        public init(inputs: StripeContracts5.PaymentIntents.Request.Update.Hooks.Inputs? = nil) {
            self.inputs = inputs
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update {
    @Form(keys: .snake)
    public struct PaymentDetails: Hashable, Sendable, Form.Coded {
        public var carRentalData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData]>?
        public var customerReference: Stripe.Change<String>?
        public var lodgingData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData]>?
        public var orderReference: Stripe.Change<String>?

        public init(
            carRentalData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.CarRentalData]>? = nil,
            customerReference: Stripe.Change<String>? = nil,
            lodgingData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Update.PaymentDetails.LodgingData]>? = nil,
            orderReference: Stripe.Change<String>? = nil
        ) {
            self.carRentalData = carRentalData
            self.customerReference = customerReference
            self.lodgingData = lodgingData
            self.orderReference = orderReference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update {
    @Form(keys: .snake)
    public struct PaymentMethodData: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.TypeValue
        public var acssDebit: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.AcssDebit?
        public var affirm: [String: String]?
        public var afterpayClearpay: [String: String]?
        public var alipay: [String: String]?
        public var allowRedisplay: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.AllowRedisplay?
        public var alma: [String: String]?
        public var amazonPay: [String: String]?
        public var auBecsDebit: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.AuBecsDebit?
        public var bacsDebit: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.BacsDebit?
        public var bancontact: [String: String]?
        public var billie: [String: String]?
        public var billingDetails: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.BillingDetails?
        public var bizum: [String: String]?
        public var blik: [String: String]?
        public var boleto: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Boleto?
        public var cashapp: [String: String]?
        public var crypto: [String: String]?
        public var customerBalance: [String: String]?
        public var eps: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Eps?
        public var fpx: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Fpx?
        public var giropay: [String: String]?
        public var grabpay: [String: String]?
        public var ideal: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Ideal?
        public var interacPresent: [String: String]?
        public var kakaoPay: [String: String]?
        public var klarna: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Klarna?
        public var konbini: [String: String]?
        public var krCard: [String: String]?
        public var link: [String: String]?
        public var mbWay: [String: String]?
        public var metadata: [String: String]?
        public var mobilepay: [String: String]?
        public var multibanco: [String: String]?
        public var naverPay: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.NaverPay?
        public var nzBankAccount: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.NzBankAccount?
        public var oxxo: [String: String]?
        public var p24: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.P24?
        public var payByBank: [String: String]?
        public var payco: [String: String]?
        public var paynow: [String: String]?
        public var paypal: [String: String]?
        public var paypay: [String: String]?
        public var payto: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Payto?
        public var pix: [String: String]?
        public var promptpay: [String: String]?
        public var radarOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.RadarOptions?
        public var revolutPay: [String: String]?
        public var samsungPay: [String: String]?
        public var satispay: [String: String]?
        public var scalapay: [String: String]?
        public var sepaDebit: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.SepaDebit?
        public var sequra: [String: String]?
        public var sofort: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Sofort?
        public var sunbit: [String: String]?
        public var swish: [String: String]?
        public var twint: [String: String]?
        public var upi: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Upi?
        public var usBankAccount: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.UsBankAccount?
        public var wechatPay: [String: String]?
        public var wero: [String: String]?
        public var zip: [String: String]?

        @inline(never)
        public init(
            type: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.TypeValue,
            acssDebit: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.AcssDebit? = nil,
            affirm: [String: String]? = nil,
            afterpayClearpay: [String: String]? = nil,
            alipay: [String: String]? = nil,
            allowRedisplay: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.AllowRedisplay? = nil,
            alma: [String: String]? = nil,
            amazonPay: [String: String]? = nil,
            auBecsDebit: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.AuBecsDebit? = nil,
            bacsDebit: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.BacsDebit? = nil,
            bancontact: [String: String]? = nil,
            billie: [String: String]? = nil,
            billingDetails: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.BillingDetails? = nil,
            bizum: [String: String]? = nil,
            blik: [String: String]? = nil,
            boleto: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Boleto? = nil,
            cashapp: [String: String]? = nil,
            crypto: [String: String]? = nil,
            customerBalance: [String: String]? = nil,
            eps: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Eps? = nil,
            fpx: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Fpx? = nil,
            giropay: [String: String]? = nil,
            grabpay: [String: String]? = nil,
            ideal: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Ideal? = nil,
            interacPresent: [String: String]? = nil,
            kakaoPay: [String: String]? = nil,
            klarna: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Klarna? = nil,
            konbini: [String: String]? = nil,
            krCard: [String: String]? = nil,
            link: [String: String]? = nil,
            mbWay: [String: String]? = nil,
            metadata: [String: String]? = nil,
            mobilepay: [String: String]? = nil,
            multibanco: [String: String]? = nil,
            naverPay: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.NaverPay? = nil,
            nzBankAccount: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.NzBankAccount? = nil,
            oxxo: [String: String]? = nil,
            p24: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.P24? = nil,
            payByBank: [String: String]? = nil,
            payco: [String: String]? = nil,
            paynow: [String: String]? = nil,
            paypal: [String: String]? = nil,
            paypay: [String: String]? = nil,
            payto: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Payto? = nil,
            pix: [String: String]? = nil,
            promptpay: [String: String]? = nil,
            radarOptions: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.RadarOptions? = nil,
            revolutPay: [String: String]? = nil,
            samsungPay: [String: String]? = nil,
            satispay: [String: String]? = nil,
            scalapay: [String: String]? = nil,
            sepaDebit: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.SepaDebit? = nil,
            sequra: [String: String]? = nil,
            sofort: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Sofort? = nil,
            sunbit: [String: String]? = nil,
            swish: [String: String]? = nil,
            twint: [String: String]? = nil,
            upi: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.Upi? = nil,
            usBankAccount: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData.UsBankAccount? = nil,
            wechatPay: [String: String]? = nil,
            wero: [String: String]? = nil,
            zip: [String: String]? = nil
        ) {
            self.type = type
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.allowRedisplay = allowRedisplay
            self.alma = alma
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.billingDetails = billingDetails
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.grabpay = grabpay
            self.ideal = ideal
            self.interacPresent = interacPresent
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mbWay = mbWay
            self.metadata = metadata
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.oxxo = oxxo
            self.p24 = p24
            self.payByBank = payByBank
            self.payco = payco
            self.paynow = paynow
            self.paypal = paypal
            self.paypay = paypay
            self.payto = payto
            self.pix = pix
            self.promptpay = promptpay
            self.radarOptions = radarOptions
            self.revolutPay = revolutPay
            self.samsungPay = samsungPay
            self.satispay = satispay
            self.scalapay = scalapay
            self.sepaDebit = sepaDebit
            self.sequra = sequra
            self.sofort = sofort
            self.sunbit = sunbit
            self.swish = swish
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
            self.wero = wero
            self.zip = zip
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var acssDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit>?
        public var affirm: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Affirm>?
        public var afterpayClearpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AfterpayClearpay>?
        public var alipay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Alipay>?
        public var alma: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Alma>?
        public var amazonPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AmazonPay>?
        public var auBecsDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AuBecsDebit>?
        public var bacsDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.BacsDebit>?
        public var bancontact: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Bancontact>?
        public var billie: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Billie>?
        public var bizum: Stripe.Change<[String: String]>?
        public var blik: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Blik>?
        public var boleto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Boleto>?
        public var card: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card>?
        public var cardPresent: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CardPresent>?
        public var cashapp: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Cashapp>?
        public var crypto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Crypto>?
        public var customerBalance: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance>?
        public var eps: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Eps>?
        public var fpx: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Fpx>?
        public var giropay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Giropay>?
        public var grabpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Grabpay>?
        public var ideal: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Ideal>?
        public var interacPresent: Stripe.Change<[String: String]>?
        public var kakaoPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.KakaoPay>?
        public var klarna: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna>?
        public var konbini: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Konbini>?
        public var krCard: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.KrCard>?
        public var link: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Link>?
        public var mbWay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.MbWay>?
        public var mobilepay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Mobilepay>?
        public var multibanco: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Multibanco>?
        public var naverPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.NaverPay>?
        public var nzBankAccount: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.NzBankAccount>?
        public var oxxo: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Oxxo>?
        public var p24: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.P24>?
        public var payByBank: Stripe.Change<[String: String]>?
        public var payco: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payco>?
        public var paynow: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Paynow>?
        public var paypal: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Paypal>?
        public var paypay: Stripe.Change<[String: String]>?
        public var payto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto>?
        public var pix: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix>?
        public var promptpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Promptpay>?
        public var revolutPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.RevolutPay>?
        public var samsungPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.SamsungPay>?
        public var satispay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Satispay>?
        public var scalapay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Scalapay>?
        public var sepaDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.SepaDebit>?
        public var sequra: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sequra>?
        public var sofort: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sofort>?
        public var sunbit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sunbit>?
        public var swish: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Swish>?
        public var twint: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Twint>?
        public var upi: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Upi>?
        public var usBankAccount: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount>?
        public var wechatPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.WechatPay>?
        public var wero: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Wero>?
        public var zip: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Zip>?

        @inline(never)
        public init(
            acssDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AcssDebit>? = nil,
            affirm: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Affirm>? = nil,
            afterpayClearpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AfterpayClearpay>? = nil,
            alipay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Alipay>? = nil,
            alma: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Alma>? = nil,
            amazonPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AmazonPay>? = nil,
            auBecsDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.AuBecsDebit>? = nil,
            bacsDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.BacsDebit>? = nil,
            bancontact: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Bancontact>? = nil,
            billie: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Billie>? = nil,
            bizum: Stripe.Change<[String: String]>? = nil,
            blik: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Blik>? = nil,
            boleto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Boleto>? = nil,
            card: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Card>? = nil,
            cardPresent: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CardPresent>? = nil,
            cashapp: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Cashapp>? = nil,
            crypto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Crypto>? = nil,
            customerBalance: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.CustomerBalance>? = nil,
            eps: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Eps>? = nil,
            fpx: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Fpx>? = nil,
            giropay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Giropay>? = nil,
            grabpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Grabpay>? = nil,
            ideal: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Ideal>? = nil,
            interacPresent: Stripe.Change<[String: String]>? = nil,
            kakaoPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.KakaoPay>? = nil,
            klarna: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Klarna>? = nil,
            konbini: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Konbini>? = nil,
            krCard: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.KrCard>? = nil,
            link: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Link>? = nil,
            mbWay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.MbWay>? = nil,
            mobilepay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Mobilepay>? = nil,
            multibanco: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Multibanco>? = nil,
            naverPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.NaverPay>? = nil,
            nzBankAccount: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.NzBankAccount>? = nil,
            oxxo: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Oxxo>? = nil,
            p24: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.P24>? = nil,
            payByBank: Stripe.Change<[String: String]>? = nil,
            payco: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payco>? = nil,
            paynow: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Paynow>? = nil,
            paypal: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Paypal>? = nil,
            paypay: Stripe.Change<[String: String]>? = nil,
            payto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Payto>? = nil,
            pix: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Pix>? = nil,
            promptpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Promptpay>? = nil,
            revolutPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.RevolutPay>? = nil,
            samsungPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.SamsungPay>? = nil,
            satispay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Satispay>? = nil,
            scalapay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Scalapay>? = nil,
            sepaDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.SepaDebit>? = nil,
            sequra: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sequra>? = nil,
            sofort: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sofort>? = nil,
            sunbit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Sunbit>? = nil,
            swish: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Swish>? = nil,
            twint: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Twint>? = nil,
            upi: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Upi>? = nil,
            usBankAccount: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.UsBankAccount>? = nil,
            wechatPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.WechatPay>? = nil,
            wero: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Wero>? = nil,
            zip: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions.Zip>? = nil
        ) {
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.alma = alma
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cardPresent = cardPresent
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.grabpay = grabpay
            self.ideal = ideal
            self.interacPresent = interacPresent
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mbWay = mbWay
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.oxxo = oxxo
            self.p24 = p24
            self.payByBank = payByBank
            self.payco = payco
            self.paynow = paynow
            self.paypal = paypal
            self.paypay = paypay
            self.payto = payto
            self.pix = pix
            self.promptpay = promptpay
            self.revolutPay = revolutPay
            self.samsungPay = samsungPay
            self.satispay = satispay
            self.scalapay = scalapay
            self.sepaDebit = sepaDebit
            self.sequra = sequra
            self.sofort = sofort
            self.sunbit = sunbit
            self.swish = swish
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
            self.wero = wero
            self.zip = zip
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Update {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Update.Shipping.Address
        public var name: String
        public var carrier: String?
        public var phone: String?
        public var trackingNumber: String?

        public init(address: StripeContracts5.PaymentIntents.Request.Update.Shipping.Address, name: String, carrier: String? = nil, phone: String? = nil, trackingNumber: String? = nil) {
            self.address = address
            self.name = name
            self.carrier = carrier
            self.phone = phone
            self.trackingNumber = trackingNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Update {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var description: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var paymentData: StripeContracts5.PaymentIntents.Request.Update.TransferData.PaymentData?

        public init(
            amount: Int64? = nil,
            description: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            paymentData: StripeContracts5.PaymentIntents.Request.Update.TransferData.PaymentData? = nil
        ) {
            self.amount = amount
            self.description = description
            self.metadata = metadata
            self.paymentData = paymentData
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.ApplyCustomerBalanceHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.PaymentIntents.Request.ApplyCustomerBalanceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.PaymentIntents.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Cancel.CancellationReason {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Cancel {
    public enum CancellationReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abandoned
        case duplicate
        case fraudulent
        case requestedByCustomer = "requested_by_customer"
    }
}

extension StripeContracts5.PaymentIntents.Request.CaptureHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.PaymentIntents.Request.CaptureHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions.Paypal {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case digitalGoods = "digital_goods"
        case donation
        case physicalGoods = "physical_goods"
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var commodityCode: String?

        public init(commodityCode: String? = nil) {
            self.commodityCode = commodityCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CardPresent: Hashable, Sendable, Form.Coded {
        public var commodityCode: String?

        public init(commodityCode: String? = nil) {
            self.commodityCode = commodityCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var imageUrl: String?
        public var productUrl: String?
        public var reference: String?
        public var subscriptionReference: String?

        public init(imageUrl: String? = nil, productUrl: String? = nil, reference: String? = nil, subscriptionReference: String? = nil) {
            self.imageUrl = imageUrl
            self.productUrl = productUrl
            self.reference = reference
            self.subscriptionReference = subscriptionReference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var category: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category?
        public var description: String?
        public var soldBy: String?

        public init(category: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category? = nil, description: String? = nil, soldBy: String? = nil) {
            self.category = category
            self.description = description
            self.soldBy = soldBy
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var card: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions.Card?
        public var cardPresent: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions.CardPresent?
        public var klarna: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions.Klarna?
        public var paypal: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions.Paypal?

        public init(
            card: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions.Card? = nil,
            cardPresent: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions.CardPresent? = nil,
            klarna: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions.Klarna? = nil,
            paypal: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions.Paypal? = nil
        ) {
            self.card = card
            self.cardPresent = cardPresent
            self.klarna = klarna
            self.paypal = paypal
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var totalTaxAmount: Int64

        public init(totalTaxAmount: Int64) {
            self.totalTaxAmount = totalTaxAmount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.AmountDetails {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var productName: String
        public var quantity: Int64
        public var unitCost: Int64
        public var discountAmount: Int64?
        public var paymentMethodOptions: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions?
        public var productCode: String?
        public var tax: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.Tax?
        public var unitOfMeasure: String?

        public init(
            productName: String,
            quantity: Int64,
            unitCost: Int64,
            discountAmount: Int64? = nil,
            paymentMethodOptions: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.PaymentMethodOptions? = nil,
            productCode: String? = nil,
            tax: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems.Tax? = nil,
            unitOfMeasure: String? = nil
        ) {
            self.productName = productName
            self.quantity = quantity
            self.unitCost = unitCost
            self.discountAmount = discountAmount
            self.paymentMethodOptions = paymentMethodOptions
            self.productCode = productCode
            self.tax = tax
            self.unitOfMeasure = unitOfMeasure
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.AmountDetails {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var amount: Stripe.Change<Int64>?
        public var fromPostalCode: Stripe.Change<String>?
        public var toPostalCode: Stripe.Change<String>?

        public init(amount: Stripe.Change<Int64>? = nil, fromPostalCode: Stripe.Change<String>? = nil, toPostalCode: Stripe.Change<String>? = nil) {
            self.amount = amount
            self.fromPostalCode = fromPostalCode
            self.toPostalCode = toPostalCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.AmountDetails {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var totalTaxAmount: Int64

        public init(totalTaxAmount: Int64) {
            self.totalTaxAmount = totalTaxAmount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.Hooks.Inputs {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var calculation: Stripe.Change<String>

        public init(calculation: Stripe.Change<String>) {
            self.calculation = calculation
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.Hooks {
    @Form(keys: .snake)
    public struct Inputs: Hashable, Sendable, Form.Coded {
        public var tax: StripeContracts5.PaymentIntents.Request.Capture.Hooks.Inputs.Tax?

        public init(tax: StripeContracts5.PaymentIntents.Request.Capture.Hooks.Inputs.Tax? = nil) {
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Distance.Unit {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Distance {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case kilometers
        case miles
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Drivers {
    @Form(keys: .snake)
    public struct DateOfBirth: Hashable, Sendable, Form.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.DropOff {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Insurances.InsuranceType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Insurances {
    public enum InsuranceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case liabilitySupplement = "liability_supplement"
        case lossDamageWaiver = "loss_damage_waiver"
        case other
        case partialDamageWaiver = "partial_damage_waiver"
        case personalAccident = "personal_accident"
        case personalEffects = "personal_effects"
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Pickup {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.ExtraCharges.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.ExtraCharges {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case extraMileage = "extra_mileage"
        case gas
        case gps
        case lateCharge = "late_charge"
        case oneWayDropOff = "one_way_drop_off"
        case other
        case parking
        case phone
        case regularMileage = "regular_mileage"
        case towing
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.RateUnit {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.Tax {
    @Form(keys: .snake)
    public struct TaxItems: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var rate: Int64?
        public var type: String?

        public init(amount: Int64? = nil, rate: Int64? = nil, type: String? = nil) {
            self.amount = amount
            self.rate = rate
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var corporateClientCode: String?
        public var coupon: String?
        public var maximumFreeMilesOrKilometers: Int64?

        public init(corporateClientCode: String? = nil, coupon: String? = nil, maximumFreeMilesOrKilometers: Int64? = nil) {
            self.corporateClientCode = corporateClientCode
            self.coupon = coupon
            self.maximumFreeMilesOrKilometers = maximumFreeMilesOrKilometers
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total {
    @Form(keys: .snake)
    public struct ExtraCharges: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var type: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.ExtraCharges.TypeValue

        public init(amount: Int64, type: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.ExtraCharges.TypeValue) {
            self.amount = amount
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total {
    public enum RateUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case days
        case kilometers
        case miles
        case months
        case weeks
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var taxExemptIndicator: Bool?
        public var taxItems: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.Tax.TaxItems]?

        public init(taxExemptIndicator: Bool? = nil, taxItems: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.Tax.TaxItems]? = nil) {
            self.taxExemptIndicator = taxExemptIndicator
            self.taxItems = taxItems
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Vehicle.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Vehicle.VehicleClass {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Vehicle {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cargoVan = "cargo_van"
        case compact
        case economy
        case exotic
        case exoticSuv = "exotic_suv"
        case fifteenPassengerVan = "fifteen_passenger_van"
        case fourWheelDrive = "four_wheel_drive"
        case fullSize = "full_size"
        case intermediate
        case largeSuv = "large_suv"
        case largeTruck = "large_truck"
        case luxury
        case mediumSuv = "medium_suv"
        case midsize
        case mini
        case minivan
        case miscellaneous
        case moped
        case movingVan = "moving_van"
        case premium
        case regular
        case smallMediumTruck = "small_medium_truck"
        case smallSuv = "small_suv"
        case special
        case standard
        case stretch
        case subcompact
        case taxi
        case twelveFootTruck = "twelve_foot_truck"
        case twelvePassengerVan = "twelve_passenger_van"
        case twentyFootTruck = "twenty_foot_truck"
        case twentyFourFootTruck = "twenty_four_foot_truck"
        case twentySixFootTruck = "twenty_six_foot_truck"
        case unique
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Vehicle {
    public enum VehicleClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case economy
        case firstClass = "first_class"
        case premiumEconomy = "premium_economy"
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Affiliate: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var name: String?

        public init(code: String? = nil, name: String? = nil) {
            self.code = code
            self.name = name
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Distance: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var unit: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Distance.Unit

        public init(amount: Int64, unit: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Distance.Unit) {
            self.amount = amount
            self.unit = unit
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Drivers: Hashable, Sendable, Form.Coded {
        public var name: String
        public var dateOfBirth: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Drivers.DateOfBirth?
        public var driverIdentificationNumber: String?
        public var driverTaxNumber: String?

        public init(
            name: String,
            dateOfBirth: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Drivers.DateOfBirth? = nil,
            driverIdentificationNumber: String? = nil,
            driverTaxNumber: String? = nil
        ) {
            self.name = name
            self.dateOfBirth = dateOfBirth
            self.driverIdentificationNumber = driverIdentificationNumber
            self.driverTaxNumber = driverTaxNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct DropOff: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.DropOff.Address
        public var time: Int64
        public var locationName: String?

        public init(address: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.DropOff.Address, time: Int64, locationName: String? = nil) {
            self.address = address
            self.time = time
            self.locationName = locationName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Insurances: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var insuranceType: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Insurances.InsuranceType
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var insuranceCompanyName: String?

        public init(
            amount: Int64,
            insuranceType: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Insurances.InsuranceType,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            insuranceCompanyName: String? = nil
        ) {
            self.amount = amount
            self.insuranceType = insuranceType
            self.currency = currency
            self.insuranceCompanyName = insuranceCompanyName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Pickup: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Pickup.Address
        public var time: Int64
        public var locationName: String?

        public init(address: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Pickup.Address, time: Int64, locationName: String? = nil) {
            self.address = address
            self.time = time
            self.locationName = locationName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Total: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var discounts: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.Discounts?
        public var extraCharges: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.ExtraCharges]?
        public var ratePerUnit: Int64?
        public var rateUnit: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.RateUnit?
        public var tax: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.Tax?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            discounts: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.Discounts? = nil,
            extraCharges: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.ExtraCharges]? = nil,
            ratePerUnit: Int64? = nil,
            rateUnit: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.RateUnit? = nil,
            tax: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total.Tax? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.discounts = discounts
            self.extraCharges = extraCharges
            self.ratePerUnit = ratePerUnit
            self.rateUnit = rateUnit
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Vehicle: Hashable, Sendable, Form.Coded {
        public var make: String?
        public var model: String?
        public var odometer: Int64?
        public var type: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Vehicle.TypeValue?
        public var vehicleClass: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Vehicle.VehicleClass?
        public var vehicleIdentificationNumber: String?

        public init(
            make: String? = nil,
            model: String? = nil,
            odometer: Int64? = nil,
            type: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Vehicle.TypeValue? = nil,
            vehicleClass: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Vehicle.VehicleClass? = nil,
            vehicleIdentificationNumber: String? = nil
        ) {
            self.make = make
            self.model = model
            self.odometer = odometer
            self.type = type
            self.vehicleClass = vehicleClass
            self.vehicleIdentificationNumber = vehicleIdentificationNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Accommodation.AccommodationType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Accommodation {
    public enum AccommodationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case apartment
        case cabana
        case house
        case penthouse
        case room
        case standard
        case suite
        case villa
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Host.HostType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Host {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Host {
    public enum HostType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hostel
        case hotel
        case owner
        case rentalAgency = "rental_agency"
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Insurances.InsuranceType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Insurances {
    public enum InsuranceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bankruptcy
        case cancelation
        case emergency
        case medical
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total.ExtraCharges.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total.ExtraCharges {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case giftShop = "gift_shop"
        case laundry
        case miniBar = "mini_bar"
        case other
        case phone
        case restaurant
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total.Tax {
    @Form(keys: .snake)
    public struct TaxItems: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var rate: Int64?
        public var type: String?

        public init(amount: Int64? = nil, rate: Int64? = nil, type: String? = nil) {
            self.amount = amount
            self.rate = rate
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var corporateClientCode: String?
        public var coupon: String?

        public init(corporateClientCode: String? = nil, coupon: String? = nil) {
            self.corporateClientCode = corporateClientCode
            self.coupon = coupon
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total {
    @Form(keys: .snake)
    public struct ExtraCharges: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var type: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total.ExtraCharges.TypeValue?

        public init(amount: Int64? = nil, type: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total.ExtraCharges.TypeValue? = nil) {
            self.amount = amount
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var taxExemptIndicator: Bool?
        public var taxItems: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total.Tax.TaxItems]?

        public init(taxExemptIndicator: Bool? = nil, taxItems: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total.Tax.TaxItems]? = nil) {
            self.taxExemptIndicator = taxExemptIndicator
            self.taxItems = taxItems
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Accommodation: Hashable, Sendable, Form.Coded {
        public var accommodationType: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Accommodation.AccommodationType?
        public var bedType: String?
        public var dailyRateAmount: Int64?
        public var nights: Int64?
        public var numberOfRooms: Int64?
        public var rateType: String?
        public var smokingIndicator: Bool?

        public init(
            accommodationType: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Accommodation.AccommodationType? = nil,
            bedType: String? = nil,
            dailyRateAmount: Int64? = nil,
            nights: Int64? = nil,
            numberOfRooms: Int64? = nil,
            rateType: String? = nil,
            smokingIndicator: Bool? = nil
        ) {
            self.accommodationType = accommodationType
            self.bedType = bedType
            self.dailyRateAmount = dailyRateAmount
            self.nights = nights
            self.numberOfRooms = numberOfRooms
            self.rateType = rateType
            self.smokingIndicator = smokingIndicator
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Affiliate: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var name: String?

        public init(code: String? = nil, name: String? = nil) {
            self.code = code
            self.name = name
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Guests: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Host: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Host.Address?
        public var countryOfDomicile: String?
        public var hostReference: String?
        public var hostType: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Host.HostType?
        public var name: String?
        public var numberOfReservations: Int64?
        public var propertyPhoneNumber: String?
        public var registeredAt: Int64?

        public init(
            address: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Host.Address? = nil,
            countryOfDomicile: String? = nil,
            hostReference: String? = nil,
            hostType: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Host.HostType? = nil,
            name: String? = nil,
            numberOfReservations: Int64? = nil,
            propertyPhoneNumber: String? = nil,
            registeredAt: Int64? = nil
        ) {
            self.address = address
            self.countryOfDomicile = countryOfDomicile
            self.hostReference = hostReference
            self.hostType = hostType
            self.name = name
            self.numberOfReservations = numberOfReservations
            self.propertyPhoneNumber = propertyPhoneNumber
            self.registeredAt = registeredAt
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Insurances: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var insuranceType: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Insurances.InsuranceType
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var insuranceCompanyName: String?

        public init(
            amount: Int64,
            insuranceType: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Insurances.InsuranceType,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            insuranceCompanyName: String? = nil
        ) {
            self.amount = amount
            self.insuranceType = insuranceType
            self.currency = currency
            self.insuranceCompanyName = insuranceCompanyName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Total: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var cashAdvances: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var discounts: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total.Discounts?
        public var extraCharges: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total.ExtraCharges]?
        public var prepaidAmount: Int64?
        public var tax: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total.Tax?

        public init(
            amount: Int64,
            cashAdvances: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            discounts: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total.Discounts? = nil,
            extraCharges: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total.ExtraCharges]? = nil,
            prepaidAmount: Int64? = nil,
            tax: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total.Tax? = nil
        ) {
            self.amount = amount
            self.cashAdvances = cashAdvances
            self.currency = currency
            self.discounts = discounts
            self.extraCharges = extraCharges
            self.prepaidAmount = prepaidAmount
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails {
    @Form(keys: .snake)
    public struct CarRentalData: Hashable, Sendable, Form.Coded {
        public var dropOff: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.DropOff
        public var pickup: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Pickup
        public var total: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total
        public var affiliate: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Affiliate?
        public var bookingNumber: String?
        public var carrierName: String?
        public var customerServicePhoneNumber: String?
        public var daysRented: Int64?
        public var distance: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Distance?
        public var drivers: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Drivers]?
        public var insurances: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Insurances]?
        public var noShowIndicator: Bool?
        public var renterName: String?
        public var vehicle: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Vehicle?

        @inline(never)
        public init(
            dropOff: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.DropOff,
            pickup: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Pickup,
            total: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Total,
            affiliate: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Affiliate? = nil,
            bookingNumber: String? = nil,
            carrierName: String? = nil,
            customerServicePhoneNumber: String? = nil,
            daysRented: Int64? = nil,
            distance: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Distance? = nil,
            drivers: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Drivers]? = nil,
            insurances: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Insurances]? = nil,
            noShowIndicator: Bool? = nil,
            renterName: String? = nil,
            vehicle: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData.Vehicle? = nil
        ) {
            self.dropOff = dropOff
            self.pickup = pickup
            self.total = total
            self.affiliate = affiliate
            self.bookingNumber = bookingNumber
            self.carrierName = carrierName
            self.customerServicePhoneNumber = customerServicePhoneNumber
            self.daysRented = daysRented
            self.distance = distance
            self.drivers = drivers
            self.insurances = insurances
            self.noShowIndicator = noShowIndicator
            self.renterName = renterName
            self.vehicle = vehicle
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails {
    @Form(keys: .snake)
    public struct LodgingData: Hashable, Sendable, Form.Coded {
        public var checkinAt: Int64
        public var checkoutAt: Int64
        public var total: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total
        public var accommodation: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Accommodation?
        public var affiliate: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Affiliate?
        public var bookingNumber: String?
        public var customerServicePhoneNumber: String?
        public var fireSafetyActComplianceIndicator: Bool?
        public var guests: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Guests]?
        public var host: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Host?
        public var insurances: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Insurances]?
        public var noShowIndicator: Bool?
        public var renterIdNumber: String?
        public var renterName: String?

        public init(
            checkinAt: Int64,
            checkoutAt: Int64,
            total: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Total,
            accommodation: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Accommodation? = nil,
            affiliate: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Affiliate? = nil,
            bookingNumber: String? = nil,
            customerServicePhoneNumber: String? = nil,
            fireSafetyActComplianceIndicator: Bool? = nil,
            guests: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Guests]? = nil,
            host: StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Host? = nil,
            insurances: [StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData.Insurances]? = nil,
            noShowIndicator: Bool? = nil,
            renterIdNumber: String? = nil,
            renterName: String? = nil
        ) {
            self.checkinAt = checkinAt
            self.checkoutAt = checkoutAt
            self.total = total
            self.accommodation = accommodation
            self.affiliate = affiliate
            self.bookingNumber = bookingNumber
            self.customerServicePhoneNumber = customerServicePhoneNumber
            self.fireSafetyActComplianceIndicator = fireSafetyActComplianceIndicator
            self.guests = guests
            self.host = host
            self.insurances = insurances
            self.noShowIndicator = noShowIndicator
            self.renterIdNumber = renterIdNumber
            self.renterName = renterName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture {
    @Form(keys: .snake)
    public struct AmountDetails: Hashable, Sendable, Form.Coded {
        public var discountAmount: Stripe.Change<Int64>?
        public var enforceArithmeticValidation: Bool?
        public var lineItems: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems]>?
        public var shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.Shipping>?
        public var tax: Stripe.Change<StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.Tax>?

        public init(
            discountAmount: Stripe.Change<Int64>? = nil,
            enforceArithmeticValidation: Bool? = nil,
            lineItems: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.LineItems]>? = nil,
            shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.Shipping>? = nil,
            tax: Stripe.Change<StripeContracts5.PaymentIntents.Request.Capture.AmountDetails.Tax>? = nil
        ) {
            self.discountAmount = discountAmount
            self.enforceArithmeticValidation = enforceArithmeticValidation
            self.lineItems = lineItems
            self.shipping = shipping
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture {
    @Form(keys: .snake)
    public struct Hooks: Hashable, Sendable, Form.Coded {
        public var inputs: StripeContracts5.PaymentIntents.Request.Capture.Hooks.Inputs?

        public init(inputs: StripeContracts5.PaymentIntents.Request.Capture.Hooks.Inputs? = nil) {
            self.inputs = inputs
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture {
    @Form(keys: .snake)
    public struct PaymentDetails: Hashable, Sendable, Form.Coded {
        public var carRentalData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData]>?
        public var customerReference: Stripe.Change<String>?
        public var lodgingData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData]>?
        public var orderReference: Stripe.Change<String>?

        public init(
            carRentalData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.CarRentalData]>? = nil,
            customerReference: Stripe.Change<String>? = nil,
            lodgingData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails.LodgingData]>? = nil,
            orderReference: Stripe.Change<String>? = nil
        ) {
            self.carRentalData = carRentalData
            self.customerReference = customerReference
            self.lodgingData = lodgingData
            self.orderReference = orderReference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Capture {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var amount: Int64?

        public init(amount: Int64? = nil) {
            self.amount = amount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.ConfirmHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.PaymentIntents.Request.ConfirmHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.AllowedPaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions.Paypal {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case digitalGoods = "digital_goods"
        case donation
        case physicalGoods = "physical_goods"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var commodityCode: String?

        public init(commodityCode: String? = nil) {
            self.commodityCode = commodityCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CardPresent: Hashable, Sendable, Form.Coded {
        public var commodityCode: String?

        public init(commodityCode: String? = nil) {
            self.commodityCode = commodityCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var imageUrl: String?
        public var productUrl: String?
        public var reference: String?
        public var subscriptionReference: String?

        public init(imageUrl: String? = nil, productUrl: String? = nil, reference: String? = nil, subscriptionReference: String? = nil) {
            self.imageUrl = imageUrl
            self.productUrl = productUrl
            self.reference = reference
            self.subscriptionReference = subscriptionReference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var category: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category?
        public var description: String?
        public var soldBy: String?

        public init(category: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category? = nil, description: String? = nil, soldBy: String? = nil) {
            self.category = category
            self.description = description
            self.soldBy = soldBy
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var card: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions.Card?
        public var cardPresent: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions.CardPresent?
        public var klarna: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions.Klarna?
        public var paypal: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions.Paypal?

        public init(
            card: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions.Card? = nil,
            cardPresent: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions.CardPresent? = nil,
            klarna: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions.Klarna? = nil,
            paypal: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions.Paypal? = nil
        ) {
            self.card = card
            self.cardPresent = cardPresent
            self.klarna = klarna
            self.paypal = paypal
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var totalTaxAmount: Int64

        public init(totalTaxAmount: Int64) {
            self.totalTaxAmount = totalTaxAmount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var productName: String
        public var quantity: Int64
        public var unitCost: Int64
        public var discountAmount: Int64?
        public var paymentMethodOptions: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions?
        public var productCode: String?
        public var tax: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.Tax?
        public var unitOfMeasure: String?

        public init(
            productName: String,
            quantity: Int64,
            unitCost: Int64,
            discountAmount: Int64? = nil,
            paymentMethodOptions: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.PaymentMethodOptions? = nil,
            productCode: String? = nil,
            tax: StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems.Tax? = nil,
            unitOfMeasure: String? = nil
        ) {
            self.productName = productName
            self.quantity = quantity
            self.unitCost = unitCost
            self.discountAmount = discountAmount
            self.paymentMethodOptions = paymentMethodOptions
            self.productCode = productCode
            self.tax = tax
            self.unitOfMeasure = unitOfMeasure
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var amount: Stripe.Change<Int64>?
        public var fromPostalCode: Stripe.Change<String>?
        public var toPostalCode: Stripe.Change<String>?

        public init(amount: Stripe.Change<Int64>? = nil, fromPostalCode: Stripe.Change<String>? = nil, toPostalCode: Stripe.Change<String>? = nil) {
            self.amount = amount
            self.fromPostalCode = fromPostalCode
            self.toPostalCode = toPostalCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var totalTaxAmount: Int64

        public init(totalTaxAmount: Int64) {
            self.totalTaxAmount = totalTaxAmount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.CaptureMethod {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.ExcludedPaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.Hooks.Inputs {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var calculation: Stripe.Change<String>

        public init(calculation: Stripe.Change<String>) {
            self.calculation = calculation
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.Hooks {
    @Form(keys: .snake)
    public struct Inputs: Hashable, Sendable, Form.Coded {
        public var tax: StripeContracts5.PaymentIntents.Request.Confirm.Hooks.Inputs.Tax?

        public init(tax: StripeContracts5.PaymentIntents.Request.Confirm.Hooks.Inputs.Tax? = nil) {
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance {
    @Form(keys: .snake)
    public struct Online: Hashable, Sendable, Form.Coded {
        public var ipAddress: String
        public var userAgent: String

        public init(ipAddress: String, userAgent: String) {
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offline
        case online
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.MandateData.SecretKeyParam {
    @Form(keys: .snake)
    public struct CustomerAcceptance: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts5.PaymentIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance.TypeValue
        public var acceptedAt: Int64?
        public var offline: [String: String]?
        public var online: StripeContracts5.PaymentIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance.Online?

        public init(
            type: StripeContracts5.PaymentIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance.TypeValue,
            acceptedAt: Int64? = nil,
            offline: [String: String]? = nil,
            online: StripeContracts5.PaymentIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance.Online? = nil
        ) {
            self.type = type
            self.acceptedAt = acceptedAt
            self.offline = offline
            self.online = online
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance {
    @Form(keys: .snake)
    public struct Online: Hashable, Sendable, Form.Coded {
        public var ipAddress: String?
        public var userAgent: String?

        public init(ipAddress: String? = nil, userAgent: String? = nil) {
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case online
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam {
    @Form(keys: .snake)
    public struct CustomerAcceptance: Hashable, Sendable, Form.Coded {
        public var online: StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance.Online
        public let type: StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance.TypeValue

        public init(online: StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance.Online) {
            self.online = online
            self.type = .online
        }

        private init(
            online: StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance.Online,
            type: StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance.TypeValue
        ) {
            self.online = online
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.MandateData {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts5.PaymentIntents.Request.Confirm.MandateData.SecretKeyParam.fields, node) { return .secretKeyParam(value) }
                if let value = Stripe.read(StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam.fields, node) { return .clientKeyParam(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .secretKeyParam(let value): try StripeContracts5.PaymentIntents.Request.Confirm.MandateData.SecretKeyParam.fields.serialize(value, into: &node)
                case .clientKeyParam(let value): try StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.MandateData {
    @Form(keys: .snake)
    public struct SecretKeyParam: Hashable, Sendable, Form.Coded {
        public var customerAcceptance: StripeContracts5.PaymentIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance

        public init(customerAcceptance: StripeContracts5.PaymentIntents.Request.Confirm.MandateData.SecretKeyParam.CustomerAcceptance) {
            self.customerAcceptance = customerAcceptance
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.MandateData {
    @Form(keys: .snake)
    public struct ClientKeyParam: Hashable, Sendable, Form.Coded {
        public var customerAcceptance: StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance

        public init(customerAcceptance: StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam.CustomerAcceptance) {
            self.customerAcceptance = customerAcceptance
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.OffSession.Choice {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.OffSession {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(Bool.fields, node) { return .flag(value) }
                if let value = Stripe.read(StripeContracts5.PaymentIntents.Request.Confirm.OffSession.Choice.fields, node) { return .choice(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .choice(let value): try StripeContracts5.PaymentIntents.Request.Confirm.OffSession.Choice.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.OffSession {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneOff = "one_off"
        case recurring
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Distance.Unit {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Distance {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case kilometers
        case miles
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Drivers {
    @Form(keys: .snake)
    public struct DateOfBirth: Hashable, Sendable, Form.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.DropOff {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Insurances.InsuranceType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Insurances {
    public enum InsuranceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case liabilitySupplement = "liability_supplement"
        case lossDamageWaiver = "loss_damage_waiver"
        case other
        case partialDamageWaiver = "partial_damage_waiver"
        case personalAccident = "personal_accident"
        case personalEffects = "personal_effects"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Pickup {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.ExtraCharges.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.ExtraCharges {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case extraMileage = "extra_mileage"
        case gas
        case gps
        case lateCharge = "late_charge"
        case oneWayDropOff = "one_way_drop_off"
        case other
        case parking
        case phone
        case regularMileage = "regular_mileage"
        case towing
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.RateUnit {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.Tax {
    @Form(keys: .snake)
    public struct TaxItems: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var rate: Int64?
        public var type: String?

        public init(amount: Int64? = nil, rate: Int64? = nil, type: String? = nil) {
            self.amount = amount
            self.rate = rate
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var corporateClientCode: String?
        public var coupon: String?
        public var maximumFreeMilesOrKilometers: Int64?

        public init(corporateClientCode: String? = nil, coupon: String? = nil, maximumFreeMilesOrKilometers: Int64? = nil) {
            self.corporateClientCode = corporateClientCode
            self.coupon = coupon
            self.maximumFreeMilesOrKilometers = maximumFreeMilesOrKilometers
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total {
    @Form(keys: .snake)
    public struct ExtraCharges: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var type: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.ExtraCharges.TypeValue

        public init(amount: Int64, type: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.ExtraCharges.TypeValue) {
            self.amount = amount
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total {
    public enum RateUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case days
        case kilometers
        case miles
        case months
        case weeks
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var taxExemptIndicator: Bool?
        public var taxItems: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.Tax.TaxItems]?

        public init(taxExemptIndicator: Bool? = nil, taxItems: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.Tax.TaxItems]? = nil) {
            self.taxExemptIndicator = taxExemptIndicator
            self.taxItems = taxItems
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Vehicle.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Vehicle.VehicleClass {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Vehicle {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cargoVan = "cargo_van"
        case compact
        case economy
        case exotic
        case exoticSuv = "exotic_suv"
        case fifteenPassengerVan = "fifteen_passenger_van"
        case fourWheelDrive = "four_wheel_drive"
        case fullSize = "full_size"
        case intermediate
        case largeSuv = "large_suv"
        case largeTruck = "large_truck"
        case luxury
        case mediumSuv = "medium_suv"
        case midsize
        case mini
        case minivan
        case miscellaneous
        case moped
        case movingVan = "moving_van"
        case premium
        case regular
        case smallMediumTruck = "small_medium_truck"
        case smallSuv = "small_suv"
        case special
        case standard
        case stretch
        case subcompact
        case taxi
        case twelveFootTruck = "twelve_foot_truck"
        case twelvePassengerVan = "twelve_passenger_van"
        case twentyFootTruck = "twenty_foot_truck"
        case twentyFourFootTruck = "twenty_four_foot_truck"
        case twentySixFootTruck = "twenty_six_foot_truck"
        case unique
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Vehicle {
    public enum VehicleClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case economy
        case firstClass = "first_class"
        case premiumEconomy = "premium_economy"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Affiliate: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var name: String?

        public init(code: String? = nil, name: String? = nil) {
            self.code = code
            self.name = name
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Distance: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var unit: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Distance.Unit

        public init(amount: Int64, unit: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Distance.Unit) {
            self.amount = amount
            self.unit = unit
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Drivers: Hashable, Sendable, Form.Coded {
        public var name: String
        public var dateOfBirth: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Drivers.DateOfBirth?
        public var driverIdentificationNumber: String?
        public var driverTaxNumber: String?

        public init(
            name: String,
            dateOfBirth: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Drivers.DateOfBirth? = nil,
            driverIdentificationNumber: String? = nil,
            driverTaxNumber: String? = nil
        ) {
            self.name = name
            self.dateOfBirth = dateOfBirth
            self.driverIdentificationNumber = driverIdentificationNumber
            self.driverTaxNumber = driverTaxNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct DropOff: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.DropOff.Address
        public var time: Int64
        public var locationName: String?

        public init(address: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.DropOff.Address, time: Int64, locationName: String? = nil) {
            self.address = address
            self.time = time
            self.locationName = locationName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Insurances: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var insuranceType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Insurances.InsuranceType
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var insuranceCompanyName: String?

        public init(
            amount: Int64,
            insuranceType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Insurances.InsuranceType,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            insuranceCompanyName: String? = nil
        ) {
            self.amount = amount
            self.insuranceType = insuranceType
            self.currency = currency
            self.insuranceCompanyName = insuranceCompanyName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Pickup: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Pickup.Address
        public var time: Int64
        public var locationName: String?

        public init(address: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Pickup.Address, time: Int64, locationName: String? = nil) {
            self.address = address
            self.time = time
            self.locationName = locationName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Total: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var discounts: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.Discounts?
        public var extraCharges: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.ExtraCharges]?
        public var ratePerUnit: Int64?
        public var rateUnit: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.RateUnit?
        public var tax: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.Tax?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            discounts: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.Discounts? = nil,
            extraCharges: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.ExtraCharges]? = nil,
            ratePerUnit: Int64? = nil,
            rateUnit: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.RateUnit? = nil,
            tax: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total.Tax? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.discounts = discounts
            self.extraCharges = extraCharges
            self.ratePerUnit = ratePerUnit
            self.rateUnit = rateUnit
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData {
    @Form(keys: .snake)
    public struct Vehicle: Hashable, Sendable, Form.Coded {
        public var make: String?
        public var model: String?
        public var odometer: Int64?
        public var type: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Vehicle.TypeValue?
        public var vehicleClass: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Vehicle.VehicleClass?
        public var vehicleIdentificationNumber: String?

        public init(
            make: String? = nil,
            model: String? = nil,
            odometer: Int64? = nil,
            type: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Vehicle.TypeValue? = nil,
            vehicleClass: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Vehicle.VehicleClass? = nil,
            vehicleIdentificationNumber: String? = nil
        ) {
            self.make = make
            self.model = model
            self.odometer = odometer
            self.type = type
            self.vehicleClass = vehicleClass
            self.vehicleIdentificationNumber = vehicleIdentificationNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Accommodation.AccommodationType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Accommodation {
    public enum AccommodationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case apartment
        case cabana
        case house
        case penthouse
        case room
        case standard
        case suite
        case villa
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Host.HostType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Host {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var postalCode: String
        public var line2: String?
        public var state: String?

        public init(city: String, country: String, line1: String, postalCode: String, line2: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.postalCode = postalCode
            self.line2 = line2
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Host {
    public enum HostType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hostel
        case hotel
        case owner
        case rentalAgency = "rental_agency"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Insurances.InsuranceType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Insurances {
    public enum InsuranceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bankruptcy
        case cancelation
        case emergency
        case medical
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total.ExtraCharges.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total.ExtraCharges {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case giftShop = "gift_shop"
        case laundry
        case miniBar = "mini_bar"
        case other
        case phone
        case restaurant
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total.Tax {
    @Form(keys: .snake)
    public struct TaxItems: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var rate: Int64?
        public var type: String?

        public init(amount: Int64? = nil, rate: Int64? = nil, type: String? = nil) {
            self.amount = amount
            self.rate = rate
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var corporateClientCode: String?
        public var coupon: String?

        public init(corporateClientCode: String? = nil, coupon: String? = nil) {
            self.corporateClientCode = corporateClientCode
            self.coupon = coupon
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total {
    @Form(keys: .snake)
    public struct ExtraCharges: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var type: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total.ExtraCharges.TypeValue?

        public init(amount: Int64? = nil, type: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total.ExtraCharges.TypeValue? = nil) {
            self.amount = amount
            self.type = type
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var taxExemptIndicator: Bool?
        public var taxItems: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total.Tax.TaxItems]?

        public init(taxExemptIndicator: Bool? = nil, taxItems: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total.Tax.TaxItems]? = nil) {
            self.taxExemptIndicator = taxExemptIndicator
            self.taxItems = taxItems
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Accommodation: Hashable, Sendable, Form.Coded {
        public var accommodationType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Accommodation.AccommodationType?
        public var bedType: String?
        public var dailyRateAmount: Int64?
        public var nights: Int64?
        public var numberOfRooms: Int64?
        public var rateType: String?
        public var smokingIndicator: Bool?

        public init(
            accommodationType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Accommodation.AccommodationType? = nil,
            bedType: String? = nil,
            dailyRateAmount: Int64? = nil,
            nights: Int64? = nil,
            numberOfRooms: Int64? = nil,
            rateType: String? = nil,
            smokingIndicator: Bool? = nil
        ) {
            self.accommodationType = accommodationType
            self.bedType = bedType
            self.dailyRateAmount = dailyRateAmount
            self.nights = nights
            self.numberOfRooms = numberOfRooms
            self.rateType = rateType
            self.smokingIndicator = smokingIndicator
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Affiliate: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var name: String?

        public init(code: String? = nil, name: String? = nil) {
            self.code = code
            self.name = name
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Guests: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Host: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Host.Address?
        public var countryOfDomicile: String?
        public var hostReference: String?
        public var hostType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Host.HostType?
        public var name: String?
        public var numberOfReservations: Int64?
        public var propertyPhoneNumber: String?
        public var registeredAt: Int64?

        public init(
            address: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Host.Address? = nil,
            countryOfDomicile: String? = nil,
            hostReference: String? = nil,
            hostType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Host.HostType? = nil,
            name: String? = nil,
            numberOfReservations: Int64? = nil,
            propertyPhoneNumber: String? = nil,
            registeredAt: Int64? = nil
        ) {
            self.address = address
            self.countryOfDomicile = countryOfDomicile
            self.hostReference = hostReference
            self.hostType = hostType
            self.name = name
            self.numberOfReservations = numberOfReservations
            self.propertyPhoneNumber = propertyPhoneNumber
            self.registeredAt = registeredAt
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Insurances: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var insuranceType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Insurances.InsuranceType
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var insuranceCompanyName: String?

        public init(
            amount: Int64,
            insuranceType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Insurances.InsuranceType,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            insuranceCompanyName: String? = nil
        ) {
            self.amount = amount
            self.insuranceType = insuranceType
            self.currency = currency
            self.insuranceCompanyName = insuranceCompanyName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData {
    @Form(keys: .snake)
    public struct Total: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var cashAdvances: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var discounts: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total.Discounts?
        public var extraCharges: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total.ExtraCharges]?
        public var prepaidAmount: Int64?
        public var tax: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total.Tax?

        public init(
            amount: Int64,
            cashAdvances: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            discounts: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total.Discounts? = nil,
            extraCharges: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total.ExtraCharges]? = nil,
            prepaidAmount: Int64? = nil,
            tax: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total.Tax? = nil
        ) {
            self.amount = amount
            self.cashAdvances = cashAdvances
            self.currency = currency
            self.discounts = discounts
            self.extraCharges = extraCharges
            self.prepaidAmount = prepaidAmount
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails {
    @Form(keys: .snake)
    public struct CarRentalData: Hashable, Sendable, Form.Coded {
        public var dropOff: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.DropOff
        public var pickup: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Pickup
        public var total: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total
        public var affiliate: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Affiliate?
        public var bookingNumber: String?
        public var carrierName: String?
        public var customerServicePhoneNumber: String?
        public var daysRented: Int64?
        public var distance: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Distance?
        public var drivers: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Drivers]?
        public var insurances: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Insurances]?
        public var noShowIndicator: Bool?
        public var renterName: String?
        public var vehicle: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Vehicle?

        @inline(never)
        public init(
            dropOff: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.DropOff,
            pickup: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Pickup,
            total: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Total,
            affiliate: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Affiliate? = nil,
            bookingNumber: String? = nil,
            carrierName: String? = nil,
            customerServicePhoneNumber: String? = nil,
            daysRented: Int64? = nil,
            distance: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Distance? = nil,
            drivers: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Drivers]? = nil,
            insurances: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Insurances]? = nil,
            noShowIndicator: Bool? = nil,
            renterName: String? = nil,
            vehicle: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData.Vehicle? = nil
        ) {
            self.dropOff = dropOff
            self.pickup = pickup
            self.total = total
            self.affiliate = affiliate
            self.bookingNumber = bookingNumber
            self.carrierName = carrierName
            self.customerServicePhoneNumber = customerServicePhoneNumber
            self.daysRented = daysRented
            self.distance = distance
            self.drivers = drivers
            self.insurances = insurances
            self.noShowIndicator = noShowIndicator
            self.renterName = renterName
            self.vehicle = vehicle
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails {
    @Form(keys: .snake)
    public struct LodgingData: Hashable, Sendable, Form.Coded {
        public var checkinAt: Int64
        public var checkoutAt: Int64
        public var total: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total
        public var accommodation: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Accommodation?
        public var affiliate: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Affiliate?
        public var bookingNumber: String?
        public var customerServicePhoneNumber: String?
        public var fireSafetyActComplianceIndicator: Bool?
        public var guests: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Guests]?
        public var host: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Host?
        public var insurances: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Insurances]?
        public var noShowIndicator: Bool?
        public var renterIdNumber: String?
        public var renterName: String?

        public init(
            checkinAt: Int64,
            checkoutAt: Int64,
            total: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Total,
            accommodation: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Accommodation? = nil,
            affiliate: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Affiliate? = nil,
            bookingNumber: String? = nil,
            customerServicePhoneNumber: String? = nil,
            fireSafetyActComplianceIndicator: Bool? = nil,
            guests: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Guests]? = nil,
            host: StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Host? = nil,
            insurances: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData.Insurances]? = nil,
            noShowIndicator: Bool? = nil,
            renterIdNumber: String? = nil,
            renterName: String? = nil
        ) {
            self.checkinAt = checkinAt
            self.checkoutAt = checkoutAt
            self.total = total
            self.accommodation = accommodation
            self.affiliate = affiliate
            self.bookingNumber = bookingNumber
            self.customerServicePhoneNumber = customerServicePhoneNumber
            self.fireSafetyActComplianceIndicator = fireSafetyActComplianceIndicator
            self.guests = guests
            self.host = host
            self.insurances = insurances
            self.noShowIndicator = noShowIndicator
            self.renterIdNumber = renterIdNumber
            self.renterName = renterName
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.BillingDetails {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Eps.Bank {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Eps {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case arzteUndApothekerBank = "arzte_und_apotheker_bank"
        case austrianAnadiBankAg = "austrian_anadi_bank_ag"
        case bankAustria = "bank_austria"
        case bankhausCarlSpangler = "bankhaus_carl_spangler"
        case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
        case bawagPskAg = "bawag_psk_ag"
        case bksBankAg = "bks_bank_ag"
        case brullKallmusBankAg = "brull_kallmus_bank_ag"
        case btvVierLanderBank = "btv_vier_lander_bank"
        case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
        case deutscheBankAg = "deutsche_bank_ag"
        case dolomitenbank
        case easybankAg = "easybank_ag"
        case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
        case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
        case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
        case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
        case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
        case hypoTirolBankAg = "hypo_tirol_bank_ag"
        case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
        case marchfelderBank = "marchfelder_bank"
        case oberbankAg = "oberbank_ag"
        case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
        case schoellerbankAg = "schoellerbank_ag"
        case spardaBankWien = "sparda_bank_wien"
        case volksbankGruppe = "volksbank_gruppe"
        case volkskreditbankAg = "volkskreditbank_ag"
        case vrBankBraunau = "vr_bank_braunau"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Fpx.Bank {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Fpx {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affinBank = "affin_bank"
        case agrobank
        case allianceBank = "alliance_bank"
        case ambank
        case bankIslam = "bank_islam"
        case bankMuamalat = "bank_muamalat"
        case bankOfChina = "bank_of_china"
        case bankRakyat = "bank_rakyat"
        case bnpParibas = "bnp_paribas"
        case bsn
        case cimb
        case citibank
        case deutscheBank = "deutsche_bank"
        case hongLeongBank = "hong_leong_bank"
        case hsbc
        case kfh
        case maybank2e
        case maybank2u
        case mbsbBank = "mbsb_bank"
        case ocbc
        case pbEnterprise = "pb_enterprise"
        case publicBank = "public_bank"
        case rhb
        case standardChartered = "standard_chartered"
        case uob
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Ideal.Bank {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Ideal {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abnAmro = "abn_amro"
        case adyen
        case asnBank = "asn_bank"
        case bunq
        case buut
        case finom
        case handelsbanken
        case ing
        case knab
        case mollie
        case moneyou
        case n26
        case nn
        case rabobank
        case regiobank
        case revolut
        case snsBank = "sns_bank"
        case triodosBank = "triodos_bank"
        case vanLanschot = "van_lanschot"
        case yoursafe
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Klarna {
    @Form(keys: .snake)
    public struct Dob: Hashable, Sendable, Form.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.NaverPay.Funding {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.NaverPay {
    public enum Funding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case points
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.P24.Bank {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.P24 {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aliorBank = "alior_bank"
        case bankMillennium = "bank_millennium"
        case bankNowyBfgSa = "bank_nowy_bfg_sa"
        case bankPekaoSa = "bank_pekao_sa"
        case bankiSpbdzielcze = "banki_spbdzielcze"
        case blik
        case bnpParibas = "bnp_paribas"
        case boz
        case citiHandlowy = "citi_handlowy"
        case creditAgricole = "credit_agricole"
        case envelobank
        case etransferPocztowy24 = "etransfer_pocztowy24"
        case getinBank = "getin_bank"
        case ideabank
        case ing
        case inteligo
        case mbankMtransfer = "mbank_mtransfer"
        case nestPrzelew = "nest_przelew"
        case noblePay = "noble_pay"
        case pbacZIpko = "pbac_z_ipko"
        case plusBank = "plus_bank"
        case santanderPrzelew24 = "santander_przelew24"
        case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
        case toyotaBank = "toyota_bank"
        case velobank
        case volkswagenBank = "volkswagen_bank"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Sofort.Country {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Sofort {
    public enum Country: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case at = "AT"
        case be = "BE"
        case de = "DE"
        case es = "ES"
        case it = "IT"
        case nl = "NL"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Upi.MandateOptions.AmountType? = nil,
            description: String? = nil,
            endDate: Int64? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.UsBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.UsBankAccount.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.UsBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.UsBankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var institutionNumber: String
        public var transitNumber: String

        public init(accountNumber: String, institutionNumber: String, transitNumber: String) {
            self.accountNumber = accountNumber
            self.institutionNumber = institutionNumber
            self.transitNumber = transitNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct AuBecsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bsbNumber: String

        public init(accountNumber: String, bsbNumber: String) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var sortCode: String?

        public init(accountNumber: String? = nil, sortCode: String? = nil) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.BillingDetails.Address>?
        public var email: Stripe.Change<String>?
        public var name: Stripe.Change<String>?
        public var phone: Stripe.Change<String>?
        public var taxId: String?

        public init(
            address: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.BillingDetails.Address>? = nil,
            email: Stripe.Change<String>? = nil,
            name: Stripe.Change<String>? = nil,
            phone: Stripe.Change<String>? = nil,
            taxId: String? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
            self.taxId = taxId
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var taxId: String

        public init(taxId: String) {
            self.taxId = taxId
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Eps.Bank?

        public init(bank: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Eps.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Fpx.Bank

        public init(bank: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Fpx.Bank) {
            self.bank = bank
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Ideal.Bank?

        public init(bank: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Ideal.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var dob: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Klarna.Dob?

        public init(dob: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Klarna.Dob? = nil) {
            self.dob = dob
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var funding: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.NaverPay.Funding?

        public init(funding: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.NaverPay.Funding? = nil) {
            self.funding = funding
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct NzBankAccount: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bankCode: String
        public var branchCode: String
        public var suffix: String
        public var accountHolderName: String?
        public var reference: String?

        public init(accountNumber: String, bankCode: String, branchCode: String, suffix: String, accountHolderName: String? = nil, reference: String? = nil) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.branchCode = branchCode
            self.suffix = suffix
            self.accountHolderName = accountHolderName
            self.reference = reference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.P24.Bank?

        public init(bank: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.P24.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var bsbNumber: String?
        public var payId: String?

        public init(accountNumber: String? = nil, bsbNumber: String? = nil, payId: String? = nil) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
            self.payId = payId
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct RadarOptions: Hashable, Sendable, Form.Coded {
        public var session: String?

        public init(session: String? = nil) {
            self.session = session
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var iban: String

        public init(iban: String) {
            self.iban = iban
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var country: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Sofort.Country

        public init(country: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Sofort.Country) {
            self.country = country
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case cashapp
        case crypto
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case link
        case mbWay = "mb_way"
        case mobilepay
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case oxxo
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Upi.MandateOptions?

        public init(mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Upi.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var accountHolderType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.UsBankAccount.AccountHolderType?
        public var accountNumber: String?
        public var accountType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.UsBankAccount.AccountType?
        public var financialConnectionsAccount: String?
        public var routingNumber: String?
        public var token: String?

        public init(
            accountHolderType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.UsBankAccount.AccountHolderType? = nil,
            accountNumber: String? = nil,
            accountType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.UsBankAccount.AccountType? = nil,
            financialConnectionsAccount: String? = nil,
            routingNumber: String? = nil,
            token: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.financialConnectionsAccount = financialConnectionsAccount
            self.routingNumber = routingNumber
            self.token = token
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case combined
        case interval
        case sporadic
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum TransactionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case personal
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var customMandateUrl: Stripe.Change<String>?
        public var intervalDescription: String?
        public var paymentSchedule: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule?
        public var transactionType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType?

        public init(
            customMandateUrl: Stripe.Change<String>? = nil,
            intervalDescription: String? = nil,
            paymentSchedule: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.PaymentSchedule? = nil,
            transactionType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType? = nil
        ) {
            self.customMandateUrl = customMandateUrl
            self.intervalDescription = intervalDescription
            self.paymentSchedule = paymentSchedule
            self.transactionType = transactionType
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Alipay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Alipay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AmazonPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AmazonPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AuBecsDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AuBecsDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.BacsDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.BacsDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.BacsDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Bancontact.PreferredLanguage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Bancontact.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Bancontact {
    public enum PreferredLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case de
        case en
        case fr
        case nl
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Bancontact {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Billie.CompanyDetails {
    @Form(keys: .snake)
    public struct RegisteredAddress: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Billie.CompanyDetails {
    public enum RegistrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chEin = "ch_ein"
        case deHrb = "de_hrb"
        case dkCvr = "dk_cvr"
        case esCif = "es_cif"
        case fiTunnus = "fi_tunnus"
        case frSiren = "fr_siren"
        case frSiret = "fr_siret"
        case itRea = "it_rea"
        case nlKvk = "nl_kvk"
        case noOrgNumber = "no_org_number"
        case noPno = "no_pno"
        case seOrgNumber = "se_org_number"
        case sePno = "se_pno"
        case ukCrn = "uk_crn"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Billie {
    @Form(keys: .snake)
    public struct CompanyDetails: Hashable, Sendable, Form.Coded {
        public var registeredAddress: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>?
        public var registeredName: String?
        public var registrationNumber: String?
        public var registrationType: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>?
        public var vat: String?

        public init(
            registeredAddress: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>? = nil,
            registeredName: String? = nil,
            registrationNumber: String? = nil,
            registrationType: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>? = nil,
            vat: String? = nil
        ) {
            self.registeredAddress = registeredAddress
            self.registeredName = registeredName
            self.registrationNumber = registrationNumber
            self.registrationType = registrationType
            self.vat = vat
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Blik.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Blik {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Blik {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Boleto.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Boleto {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.Installments.Plan.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.Installments.Plan {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bonus
        case fixedCount = "fixed_count"
        case revolving
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.Installments {
    @Form(keys: .snake)
    public struct Plan: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.Installments.Plan.TypeValue
        public var count: Int64?
        public var interval: String?

        public init(type: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.Installments.Plan.TypeValue, count: Int64? = nil, interval: String? = nil) {
            self.type = type
            self.count = count
            self.interval = interval
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case sporadic
        case week
        case year
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.Network {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestExtendedAuthorization {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestIncrementalAuthorization {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestMulticapture {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestOvercapture {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestThreeDSecure {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.SetupCredentialUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.StoredCredentialUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.ExemptionIndicator {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires {
    public enum CbAvalgo: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
        case _2 = "2"
        case _3 = "3"
        case _4 = "4"
        case a = "A"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions {
    @Form(keys: .snake)
    public struct CartesBancaires: Hashable, Sendable, Form.Coded {
        public var cbAvalgo: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo
        public var cbExemption: String?
        public var cbScore: Int64?

        public init(
            cbAvalgo: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires.CbAvalgo,
            cbExemption: String? = nil,
            cbScore: Int64? = nil
        ) {
            self.cbAvalgo = cbAvalgo
            self.cbExemption = cbExemption
            self.cbScore = cbScore
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.Version {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure {
    public enum AresTransStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a = "A"
        case c = "C"
        case i = "I"
        case n = "N"
        case r = "R"
        case u = "U"
        case y = "Y"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure {
    public enum ElectronicCommerceIndicator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _01 = "01"
        case _02 = "02"
        case _05 = "05"
        case _06 = "06"
        case _07 = "07"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure {
    public enum ExemptionIndicator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lowRisk = "low_risk"
        case none
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure {
    @Form(keys: .snake)
    public struct NetworkOptions: Hashable, Sendable, Form.Coded {
        public var cartesBancaires: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires?

        public init(cartesBancaires: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions.CartesBancaires? = nil) {
            self.cartesBancaires = cartesBancaires
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure {
    public enum Version: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _102 = "1.0.2"
        case _210 = "2.1.0"
        case _220 = "2.2.0"
        case _230 = "2.3.0"
        case _231 = "2.3.1"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct Installments: Hashable, Sendable, Form.Coded {
        public var enabled: Bool?
        public var plan: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.Installments.Plan>?

        public init(enabled: Bool? = nil, plan: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.Installments.Plan>? = nil) {
            self.enabled = enabled
            self.plan = plan
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var amountType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions.AmountType
        public var interval: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions.Interval
        public var reference: String
        public var startDate: Int64
        public var description: String?
        public var endDate: Int64?
        public var intervalCount: Int64?
        public var supportedTypes: [String]?

        public init(
            amount: Int64,
            amountType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions.AmountType,
            interval: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions.Interval,
            reference: String,
            startDate: Int64,
            description: String? = nil,
            endDate: Int64? = nil,
            intervalCount: Int64? = nil,
            supportedTypes: [String]? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.interval = interval
            self.reference = reference
            self.startDate = startDate
            self.description = description
            self.endDate = endDate
            self.intervalCount = intervalCount
            self.supportedTypes = supportedTypes
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case amex
        case cartesBancaires = "cartes_bancaires"
        case diners
        case discover
        case eftposAu = "eftpos_au"
        case girocard
        case interac
        case jcb
        case link
        case mastercard
        case unionpay
        case unknown
        case visa
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card {
    public enum RequestExtendedAuthorization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card {
    public enum RequestIncrementalAuthorization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card {
    public enum RequestMulticapture: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card {
    public enum RequestOvercapture: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ifAvailable = "if_available"
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card {
    public enum RequestThreeDSecure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case automatic
        case challenge
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card {
    public enum SetupCredentialUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card {
    public enum StoredCredentialUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct ThreeDSecure: Hashable, Sendable, Form.Coded {
        public var cryptogram: String
        public var transactionId: String
        public var version: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.Version
        public var aresTransStatus: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus?
        public var electronicCommerceIndicator: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator?
        public var exemptionIndicator: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.ExemptionIndicator?
        public var networkOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions?
        public var requestorChallengeIndicator: String?

        public init(
            cryptogram: String,
            transactionId: String,
            version: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.Version,
            aresTransStatus: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.AresTransStatus? = nil,
            electronicCommerceIndicator: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.ElectronicCommerceIndicator? = nil,
            exemptionIndicator: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.ExemptionIndicator? = nil,
            networkOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure.NetworkOptions? = nil,
            requestorChallengeIndicator: String? = nil
        ) {
            self.cryptogram = cryptogram
            self.transactionId = transactionId
            self.version = version
            self.aresTransStatus = aresTransStatus
            self.electronicCommerceIndicator = electronicCommerceIndicator
            self.exemptionIndicator = exemptionIndicator
            self.networkOptions = networkOptions
            self.requestorChallengeIndicator = requestorChallengeIndicator
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CardPresent.CaptureMethod {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CardPresent.Routing.RequestedPriority {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CardPresent.Routing {
    public enum RequestedPriority: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case domestic
        case international
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CardPresent {
    public enum CaptureMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case manual
        case manualPreferred = "manual_preferred"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CardPresent {
    @Form(keys: .snake)
    public struct Routing: Hashable, Sendable, Form.Coded {
        public var requestedPriority: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CardPresent.Routing.RequestedPriority?

        public init(requestedPriority: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CardPresent.Routing.RequestedPriority? = nil) {
            self.requestedPriority = requestedPriority
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Cashapp.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Cashapp {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance.BankTransfer.RequestedAddressTypes {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance.BankTransfer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance.BankTransfer {
    @Form(keys: .snake)
    public struct EuBankTransfer: Hashable, Sendable, Form.Coded {
        public var country: String

        public init(country: String) {
            self.country = country
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance.BankTransfer {
    public enum RequestedAddressTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aba
        case iban
        case sepa
        case sortCode = "sort_code"
        case spei
        case swift
        case zengin
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance.BankTransfer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case euBankTransfer = "eu_bank_transfer"
        case gbBankTransfer = "gb_bank_transfer"
        case jpBankTransfer = "jp_bank_transfer"
        case mxBankTransfer = "mx_bank_transfer"
        case usBankTransfer = "us_bank_transfer"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance {
    @Form(keys: .snake)
    public struct BankTransfer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance.BankTransfer.TypeValue
        public var euBankTransfer: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer?
        public var requestedAddressTypes: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance.BankTransfer.RequestedAddressTypes]?

        public init(
            type: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance.BankTransfer.TypeValue,
            euBankTransfer: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer? = nil,
            requestedAddressTypes: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance.BankTransfer.RequestedAddressTypes]? = nil
        ) {
            self.type = type
            self.euBankTransfer = euBankTransfer
            self.requestedAddressTypes = requestedAddressTypes
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Ideal.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Ideal {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.KakaoPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.KakaoPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.OnDemand {
    public enum PurchaseInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.PreferredLocale {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions {
    @Form(keys: .snake)
    public struct NextBilling: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var date: String

        public init(amount: Int64, date: String) {
            self.amount = amount
            self.date = date
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna {
    @Form(keys: .snake)
    public struct OnDemand: Hashable, Sendable, Form.Coded {
        public var averageAmount: Int64?
        public var maximumAmount: Int64?
        public var minimumAmount: Int64?
        public var purchaseInterval: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval?
        public var purchaseIntervalCount: Int64?

        public init(
            averageAmount: Int64? = nil,
            maximumAmount: Int64? = nil,
            minimumAmount: Int64? = nil,
            purchaseInterval: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.OnDemand.PurchaseInterval? = nil,
            purchaseIntervalCount: Int64? = nil
        ) {
            self.averageAmount = averageAmount
            self.maximumAmount = maximumAmount
            self.minimumAmount = minimumAmount
            self.purchaseInterval = purchaseInterval
            self.purchaseIntervalCount = purchaseIntervalCount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna {
    public enum PreferredLocale: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case csCz = "cs-CZ"
        case daDk = "da-DK"
        case deAt = "de-AT"
        case deCh = "de-CH"
        case deDe = "de-DE"
        case elGr = "el-GR"
        case enAt = "en-AT"
        case enAu = "en-AU"
        case enBe = "en-BE"
        case enCa = "en-CA"
        case enCh = "en-CH"
        case enCz = "en-CZ"
        case enDe = "en-DE"
        case enDk = "en-DK"
        case enEs = "en-ES"
        case enFi = "en-FI"
        case enFr = "en-FR"
        case enGb = "en-GB"
        case enGr = "en-GR"
        case enIe = "en-IE"
        case enIt = "en-IT"
        case enNl = "en-NL"
        case enNo = "en-NO"
        case enNz = "en-NZ"
        case enPl = "en-PL"
        case enPt = "en-PT"
        case enRo = "en-RO"
        case enSe = "en-SE"
        case enUs = "en-US"
        case esEs = "es-ES"
        case esUs = "es-US"
        case fiFi = "fi-FI"
        case frBe = "fr-BE"
        case frCa = "fr-CA"
        case frCh = "fr-CH"
        case frFr = "fr-FR"
        case itCh = "it-CH"
        case itIt = "it-IT"
        case nbNo = "nb-NO"
        case nlBe = "nl-BE"
        case nlNl = "nl-NL"
        case plPl = "pl-PL"
        case ptPt = "pt-PT"
        case roRo = "ro-RO"
        case svFi = "sv-FI"
        case svSe = "sv-SE"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna {
    @Form(keys: .snake)
    public struct Subscriptions: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions.Interval
        public var reference: String
        public var intervalCount: Int64?
        public var name: String?
        public var nextBilling: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions.NextBilling?

        public init(
            interval: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions.Interval,
            reference: String,
            intervalCount: Int64? = nil,
            name: String? = nil,
            nextBilling: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions.NextBilling? = nil
        ) {
            self.interval = interval
            self.reference = reference
            self.intervalCount = intervalCount
            self.name = name
            self.nextBilling = nextBilling
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.KrCard.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.KrCard {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Link.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Link {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.NaverPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.NaverPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.NzBankAccount.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.NzBankAccount {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Paypal.PreferredLocale {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Paypal.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Paypal {
    public enum PreferredLocale: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case csCz = "cs-CZ"
        case daDk = "da-DK"
        case deAt = "de-AT"
        case deDe = "de-DE"
        case deLu = "de-LU"
        case elGr = "el-GR"
        case enGb = "en-GB"
        case enUs = "en-US"
        case esEs = "es-ES"
        case fiFi = "fi-FI"
        case frBe = "fr-BE"
        case frFr = "fr-FR"
        case frLu = "fr-LU"
        case huHu = "hu-HU"
        case itIt = "it-IT"
        case nlBe = "nl-BE"
        case nlNl = "nl-NL"
        case plPl = "pl-PL"
        case ptPt = "pt-PT"
        case skSk = "sk-SK"
        case svSe = "sv-SE"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Paypal {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adhoc
        case annual
        case daily
        case fortnightly
        case monthly
        case quarterly
        case semiAnnual = "semi_annual"
        case weekly
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions {
    public enum Purpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dependantSupport = "dependant_support"
        case government
        case loan
        case mortgage
        case other
        case pension
        case personal
        case retail
        case salary
        case tax
        case utility
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Stripe.Change<Int64>?
        public var amountType: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.AmountType>?
        public var endDate: Stripe.Change<String>?
        public var paymentSchedule: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>?
        public var paymentsPerPeriod: Stripe.Change<Int64>?
        public var purpose: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.Purpose>?

        public init(
            amount: Stripe.Change<Int64>? = nil,
            amountType: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.AmountType>? = nil,
            endDate: Stripe.Change<String>? = nil,
            paymentSchedule: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.PaymentSchedule>? = nil,
            paymentsPerPeriod: Stripe.Change<Int64>? = nil,
            purpose: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions.Purpose>? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
            self.paymentsPerPeriod = paymentsPerPeriod
            self.purpose = purpose
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case halfyearly
        case monthly
        case quarterly
        case weekly
        case yearly
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountIncludesIof: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof?
        public var amountType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.AmountType?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var endDate: String?
        public var paymentSchedule: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule?
        public var reference: String?
        public var startDate: String?

        public init(
            amount: Int64? = nil,
            amountIncludesIof: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof? = nil,
            amountType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.AmountType? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            endDate: String? = nil,
            paymentSchedule: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule? = nil,
            reference: String? = nil,
            startDate: String? = nil
        ) {
            self.amount = amount
            self.amountIncludesIof = amountIncludesIof
            self.amountType = amountType
            self.currency = currency
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
            self.reference = reference
            self.startDate = startDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.RevolutPay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.RevolutPay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Satispay.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Satispay {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.SepaDebit.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.SepaDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var referencePrefix: Stripe.Change<String>?

        public init(referencePrefix: Stripe.Change<String>? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.SepaDebit {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sofort.PreferredLanguage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sofort.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sofort {
    public enum PreferredLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case de
        case en
        case es
        case fr
        case it
        case nl
        case pl
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sofort {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Twint.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Twint {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Upi.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Upi.MandateOptions.AmountType? = nil,
            description: String? = nil,
            endDate: Int64? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Upi {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters {
    public enum AccountSubcategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    @Form(keys: .snake)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var accountSubcategories: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]?

        public init(accountSubcategories: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]? = nil) {
            self.accountSubcategories = accountSubcategories
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Permissions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod = "payment_method"
        case transactions
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Prefetch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case transactions
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.Networks.Requested {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.Networks {
    public enum Requested: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
        case usDomesticWire = "us_domestic_wire"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.TransactionPurpose {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct FinancialConnections: Hashable, Sendable, Form.Coded {
        public var filters: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters?
        public var permissions: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]?
        public var prefetch: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]?
        public var returnUrl: String?

        public init(
            filters: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters? = nil,
            permissions: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]? = nil,
            prefetch: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]? = nil,
            returnUrl: String? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var collectionMethod: String?

        public init(collectionMethod: String? = nil) {
            self.collectionMethod = collectionMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct Networks: Hashable, Sendable, Form.Coded {
        public var requested: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.Networks.Requested]?

        public init(requested: [StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.Networks.Requested]? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount {
    public enum TransactionPurpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case goods
        case other
        case services
        case unspecified
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.WechatPay.Client {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.WechatPay {
    public enum Client: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case android
        case ios
        case web
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.SetupFutureUsage>?
        public var targetDate: String?
        public var verificationMethod: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.VerificationMethod?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.SetupFutureUsage>? = nil,
            targetDate: String? = nil,
            verificationMethod: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit.VerificationMethod? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Affirm: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var preferredLocale: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, preferredLocale: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.preferredLocale = preferredLocale
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AfterpayClearpay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var reference: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, reference: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.reference = reference
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Alipay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Alipay.SetupFutureUsage>?

        public init(setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Alipay.SetupFutureUsage>? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Alma: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AmazonPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AmazonPay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AmazonPay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AuBecsDebit: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AuBecsDebit.SetupFutureUsage>?
        public var targetDate: String?

        public init(setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AuBecsDebit.SetupFutureUsage>? = nil, targetDate: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.BacsDebit.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.BacsDebit.SetupFutureUsage>?
        public var targetDate: String?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.BacsDebit.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.BacsDebit.SetupFutureUsage>? = nil,
            targetDate: String? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Bancontact: Hashable, Sendable, Form.Coded {
        public var preferredLanguage: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Bancontact.PreferredLanguage?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Bancontact.SetupFutureUsage>?

        public init(
            preferredLanguage: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Bancontact.PreferredLanguage? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Bancontact.SetupFutureUsage>? = nil
        ) {
            self.preferredLanguage = preferredLanguage
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Billie: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var companyDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Billie.CompanyDetails>?
        public var reference: String?

        public init(
            captureMethod: String? = nil,
            companyDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Billie.CompanyDetails>? = nil,
            reference: String? = nil
        ) {
            self.captureMethod = captureMethod
            self.companyDetails = companyDetails
            self.reference = reference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Blik: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Blik.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Blik.SetupFutureUsage>?

        public init(
            code: String? = nil,
            mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Blik.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Blik.SetupFutureUsage>? = nil
        ) {
            self.code = code
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var expiresAfterDays: Int64?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Boleto.SetupFutureUsage>?

        public init(expiresAfterDays: Int64? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Boleto.SetupFutureUsage>? = nil) {
            self.expiresAfterDays = expiresAfterDays
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var cvcToken: String?
        public var installments: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.Installments?
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions?
        public var network: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.Network?
        public var requestExtendedAuthorization: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestExtendedAuthorization?
        public var requestIncrementalAuthorization: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestIncrementalAuthorization?
        public var requestMulticapture: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestMulticapture?
        public var requestOvercapture: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestOvercapture?
        public var requestThreeDSecure: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestThreeDSecure?
        public var requireCvcRecollection: Bool?
        public var setupCredentialUsage: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.SetupCredentialUsage?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.SetupFutureUsage>?
        public var statementDescriptorSuffixKana: Stripe.Change<String>?
        public var statementDescriptorSuffixKanji: Stripe.Change<String>?
        public var storedCredentialUsage: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.StoredCredentialUsage?
        public var threeDSecure: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure?

        @inline(never)
        public init(
            captureMethod: String? = nil,
            cvcToken: String? = nil,
            installments: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.Installments? = nil,
            mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.MandateOptions? = nil,
            network: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.Network? = nil,
            requestExtendedAuthorization: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestExtendedAuthorization? = nil,
            requestIncrementalAuthorization: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestIncrementalAuthorization? = nil,
            requestMulticapture: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestMulticapture? = nil,
            requestOvercapture: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestOvercapture? = nil,
            requestThreeDSecure: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.RequestThreeDSecure? = nil,
            requireCvcRecollection: Bool? = nil,
            setupCredentialUsage: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.SetupCredentialUsage? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.SetupFutureUsage>? = nil,
            statementDescriptorSuffixKana: Stripe.Change<String>? = nil,
            statementDescriptorSuffixKanji: Stripe.Change<String>? = nil,
            storedCredentialUsage: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.StoredCredentialUsage? = nil,
            threeDSecure: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card.ThreeDSecure? = nil
        ) {
            self.captureMethod = captureMethod
            self.cvcToken = cvcToken
            self.installments = installments
            self.mandateOptions = mandateOptions
            self.network = network
            self.requestExtendedAuthorization = requestExtendedAuthorization
            self.requestIncrementalAuthorization = requestIncrementalAuthorization
            self.requestMulticapture = requestMulticapture
            self.requestOvercapture = requestOvercapture
            self.requestThreeDSecure = requestThreeDSecure
            self.requireCvcRecollection = requireCvcRecollection
            self.setupCredentialUsage = setupCredentialUsage
            self.setupFutureUsage = setupFutureUsage
            self.statementDescriptorSuffixKana = statementDescriptorSuffixKana
            self.statementDescriptorSuffixKanji = statementDescriptorSuffixKanji
            self.storedCredentialUsage = storedCredentialUsage
            self.threeDSecure = threeDSecure
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CardPresent: Hashable, Sendable, Form.Coded {
        public var captureMethod: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CardPresent.CaptureMethod?
        public var requestExtendedAuthorization: Bool?
        public var requestIncrementalAuthorizationSupport: Bool?
        public var routing: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CardPresent.Routing?

        public init(
            captureMethod: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CardPresent.CaptureMethod? = nil,
            requestExtendedAuthorization: Bool? = nil,
            requestIncrementalAuthorizationSupport: Bool? = nil,
            routing: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CardPresent.Routing? = nil
        ) {
            self.captureMethod = captureMethod
            self.requestExtendedAuthorization = requestExtendedAuthorization
            self.requestIncrementalAuthorizationSupport = requestIncrementalAuthorizationSupport
            self.routing = routing
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Cashapp: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Cashapp.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Cashapp.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Crypto: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CustomerBalance: Hashable, Sendable, Form.Coded {
        public var bankTransfer: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance.BankTransfer?
        public var fundingType: String?
        public var setupFutureUsage: String?

        public init(
            bankTransfer: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance.BankTransfer? = nil,
            fundingType: String? = nil,
            setupFutureUsage: String? = nil
        ) {
            self.bankTransfer = bankTransfer
            self.fundingType = fundingType
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Giropay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Grabpay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Ideal.SetupFutureUsage>?

        public init(setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Ideal.SetupFutureUsage>? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct KakaoPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.KakaoPay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.KakaoPay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var onDemand: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.OnDemand?
        public var preferredLocale: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.PreferredLocale?
        public var setupFutureUsage: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.SetupFutureUsage?
        public var subscriptions: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions]>?

        public init(
            captureMethod: String? = nil,
            onDemand: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.OnDemand? = nil,
            preferredLocale: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.PreferredLocale? = nil,
            setupFutureUsage: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.SetupFutureUsage? = nil,
            subscriptions: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna.Subscriptions]>? = nil
        ) {
            self.captureMethod = captureMethod
            self.onDemand = onDemand
            self.preferredLocale = preferredLocale
            self.setupFutureUsage = setupFutureUsage
            self.subscriptions = subscriptions
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Konbini: Hashable, Sendable, Form.Coded {
        public var confirmationNumber: Stripe.Change<String>?
        public var expiresAfterDays: Stripe.Change<Int64>?
        public var expiresAt: Stripe.Change<Int64>?
        public var productDescription: Stripe.Change<String>?
        public var setupFutureUsage: String?

        public init(
            confirmationNumber: Stripe.Change<String>? = nil,
            expiresAfterDays: Stripe.Change<Int64>? = nil,
            expiresAt: Stripe.Change<Int64>? = nil,
            productDescription: Stripe.Change<String>? = nil,
            setupFutureUsage: String? = nil
        ) {
            self.confirmationNumber = confirmationNumber
            self.expiresAfterDays = expiresAfterDays
            self.expiresAt = expiresAt
            self.productDescription = productDescription
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct KrCard: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.KrCard.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.KrCard.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Link: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Link.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Link.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct MbWay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Mobilepay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Multibanco: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.NaverPay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.NaverPay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct NzBankAccount: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.NzBankAccount.SetupFutureUsage>?
        public var targetDate: String?

        public init(setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.NzBankAccount.SetupFutureUsage>? = nil, targetDate: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Oxxo: Hashable, Sendable, Form.Coded {
        public var expiresAfterDays: Int64?
        public var setupFutureUsage: String?

        public init(expiresAfterDays: Int64? = nil, setupFutureUsage: String? = nil) {
            self.expiresAfterDays = expiresAfterDays
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?
        public var tosShownAndAccepted: Bool?

        public init(setupFutureUsage: String? = nil, tosShownAndAccepted: Bool? = nil) {
            self.setupFutureUsage = setupFutureUsage
            self.tosShownAndAccepted = tosShownAndAccepted
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payco: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paynow: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var preferredLocale: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Paypal.PreferredLocale?
        public var reference: String?
        public var riskCorrelationId: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Paypal.SetupFutureUsage>?

        public init(
            captureMethod: String? = nil,
            preferredLocale: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Paypal.PreferredLocale? = nil,
            reference: String? = nil,
            riskCorrelationId: String? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Paypal.SetupFutureUsage>? = nil
        ) {
            self.captureMethod = captureMethod
            self.preferredLocale = preferredLocale
            self.reference = reference
            self.riskCorrelationId = riskCorrelationId
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.SetupFutureUsage>?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto.SetupFutureUsage>? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Pix: Hashable, Sendable, Form.Coded {
        public var amountIncludesIof: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.AmountIncludesIof?
        public var expiresAfterSeconds: Int64?
        public var expiresAt: Int64?
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions?
        public var setupFutureUsage: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.SetupFutureUsage?

        public init(
            amountIncludesIof: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.AmountIncludesIof? = nil,
            expiresAfterSeconds: Int64? = nil,
            expiresAt: Int64? = nil,
            mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.MandateOptions? = nil,
            setupFutureUsage: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix.SetupFutureUsage? = nil
        ) {
            self.amountIncludesIof = amountIncludesIof
            self.expiresAfterSeconds = expiresAfterSeconds
            self.expiresAt = expiresAt
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Promptpay: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct RevolutPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.RevolutPay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.RevolutPay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct SamsungPay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Satispay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Satispay.SetupFutureUsage>?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Satispay.SetupFutureUsage>? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Scalapay: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.SepaDebit.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.SepaDebit.SetupFutureUsage>?
        public var targetDate: String?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.SepaDebit.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.SepaDebit.SetupFutureUsage>? = nil,
            targetDate: String? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Sequra: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var preferredLanguage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sofort.PreferredLanguage>?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sofort.SetupFutureUsage>?

        public init(
            preferredLanguage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sofort.PreferredLanguage>? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sofort.SetupFutureUsage>? = nil
        ) {
            self.preferredLanguage = preferredLanguage
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Sunbit: Hashable, Sendable, Form.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Swish: Hashable, Sendable, Form.Coded {
        public var reference: Stripe.Change<String>?
        public var setupFutureUsage: String?

        public init(reference: Stripe.Change<String>? = nil, setupFutureUsage: String? = nil) {
            self.reference = reference
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Twint: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Twint.SetupFutureUsage?

        public init(setupFutureUsage: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Twint.SetupFutureUsage? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Upi.MandateOptions?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Upi.SetupFutureUsage>?

        public init(
            mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Upi.MandateOptions? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Upi.SetupFutureUsage>? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var financialConnections: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections?
        public var mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.MandateOptions?
        public var networks: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.Networks?
        public var setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.SetupFutureUsage>?
        public var targetDate: String?
        public var transactionPurpose: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.TransactionPurpose>?
        public var verificationMethod: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.VerificationMethod?

        public init(
            financialConnections: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.FinancialConnections? = nil,
            mandateOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.MandateOptions? = nil,
            networks: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.Networks? = nil,
            setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.SetupFutureUsage>? = nil,
            targetDate: String? = nil,
            transactionPurpose: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.TransactionPurpose>? = nil,
            verificationMethod: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.mandateOptions = mandateOptions
            self.networks = networks
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
            self.transactionPurpose = transactionPurpose
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct WechatPay: Hashable, Sendable, Form.Coded {
        public var appId: String?
        public var client: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.WechatPay.Client?
        public var setupFutureUsage: String?

        public init(appId: String? = nil, client: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.WechatPay.Client? = nil, setupFutureUsage: String? = nil) {
            self.appId = appId
            self.client = client
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Wero: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Zip: Hashable, Sendable, Form.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.Confirm.Shipping {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm {
    public enum AllowedPaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case bokuPromptpay = "boku_promptpay"
        case boleto
        case capchasePay = "capchase_pay"
        case card
        case cardPresent = "card_present"
        case cashapp
        case checkScan = "check_scan"
        case clickToPay = "click_to_pay"
        case crypto
        case customerBalance = "customer_balance"
        case demoPay = "demo_pay"
        case duitnow
        case dummyAuthPush = "dummy_auth_push"
        case dummyPassthroughCard = "dummy_passthrough_card"
        case edenred
        case eps
        case fpx
        case gcash
        case getbalance
        case giftCard = "gift_card"
        case giropay
        case gopay
        case grabpay
        case idBankTransfer = "id_bank_transfer"
        case ideal
        case interacPresent = "interac_present"
        case kakaoPay = "kakao_pay"
        case klarna
        case knet
        case konbini
        case krCard = "kr_card"
        case krMarket = "kr_market"
        case kriya
        case link
        case mbWay = "mb_way"
        case mobilepay
        case momo
        case mondu
        case multibanco
        case naverPay = "naver_pay"
        case netbanking
        case ngBank = "ng_bank"
        case ngBankTransfer = "ng_bank_transfer"
        case ngCard = "ng_card"
        case ngMarket = "ng_market"
        case ngUssd = "ng_ussd"
        case ngWallet = "ng_wallet"
        case nzBankAccount = "nz_bank_account"
        case octopus
        case oxxo
        case p24
        case paperCheck = "paper_check"
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case qris
        case rechnung
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case shopPay = "shop_pay"
        case shopeepay
        case sofort
        case southKoreaMarket = "south_korea_market"
        case stripeBalance = "stripe_balance"
        case sunbit
        case swish
        case tamara
        case testPay = "test_pay"
        case touchNGo = "touch_n_go"
        case truemoney
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case usCashVoucher = "us_cash_voucher"
        case vipps
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm {
    @Form(keys: .snake)
    public struct AmountDetails: Hashable, Sendable, Form.Coded {
        public var discountAmount: Stripe.Change<Int64>?
        public var enforceArithmeticValidation: Bool?
        public var lineItems: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems]>?
        public var shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.Shipping>?
        public var tax: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.Tax>?

        public init(
            discountAmount: Stripe.Change<Int64>? = nil,
            enforceArithmeticValidation: Bool? = nil,
            lineItems: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.LineItems]>? = nil,
            shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.Shipping>? = nil,
            tax: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails.Tax>? = nil
        ) {
            self.discountAmount = discountAmount
            self.enforceArithmeticValidation = enforceArithmeticValidation
            self.lineItems = lineItems
            self.shipping = shipping
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm {
    public enum CaptureMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case automaticAsync = "automatic_async"
        case manual
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm {
    public enum ExcludedPaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case mbWay = "mb_way"
        case mobilepay
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case oxxo
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm {
    @Form(keys: .snake)
    public struct Hooks: Hashable, Sendable, Form.Coded {
        public var inputs: StripeContracts5.PaymentIntents.Request.Confirm.Hooks.Inputs?

        public init(inputs: StripeContracts5.PaymentIntents.Request.Confirm.Hooks.Inputs? = nil) {
            self.inputs = inputs
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm {
    public indirect enum MandateData: Hashable, Sendable, Form.Coded {
        case secretKeyParam(StripeContracts5.PaymentIntents.Request.Confirm.MandateData.SecretKeyParam)
        case clientKeyParam(StripeContracts5.PaymentIntents.Request.Confirm.MandateData.ClientKeyParam)
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm {
    public indirect enum OffSession: Hashable, Sendable, Form.Coded {
        case flag(Bool)
        case choice(StripeContracts5.PaymentIntents.Request.Confirm.OffSession.Choice)
        case other(String)
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm {
    @Form(keys: .snake)
    public struct PaymentDetails: Hashable, Sendable, Form.Coded {
        public var carRentalData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData]>?
        public var customerReference: Stripe.Change<String>?
        public var lodgingData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData]>?
        public var orderReference: Stripe.Change<String>?

        public init(
            carRentalData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.CarRentalData]>? = nil,
            customerReference: Stripe.Change<String>? = nil,
            lodgingData: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails.LodgingData]>? = nil,
            orderReference: Stripe.Change<String>? = nil
        ) {
            self.carRentalData = carRentalData
            self.customerReference = customerReference
            self.lodgingData = lodgingData
            self.orderReference = orderReference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm {
    @Form(keys: .snake)
    public struct PaymentMethodData: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.TypeValue
        public var acssDebit: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.AcssDebit?
        public var affirm: [String: String]?
        public var afterpayClearpay: [String: String]?
        public var alipay: [String: String]?
        public var allowRedisplay: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.AllowRedisplay?
        public var alma: [String: String]?
        public var amazonPay: [String: String]?
        public var auBecsDebit: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.AuBecsDebit?
        public var bacsDebit: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.BacsDebit?
        public var bancontact: [String: String]?
        public var billie: [String: String]?
        public var billingDetails: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.BillingDetails?
        public var bizum: [String: String]?
        public var blik: [String: String]?
        public var boleto: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Boleto?
        public var cashapp: [String: String]?
        public var crypto: [String: String]?
        public var customerBalance: [String: String]?
        public var eps: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Eps?
        public var fpx: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Fpx?
        public var giropay: [String: String]?
        public var grabpay: [String: String]?
        public var ideal: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Ideal?
        public var interacPresent: [String: String]?
        public var kakaoPay: [String: String]?
        public var klarna: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Klarna?
        public var konbini: [String: String]?
        public var krCard: [String: String]?
        public var link: [String: String]?
        public var mbWay: [String: String]?
        public var metadata: [String: String]?
        public var mobilepay: [String: String]?
        public var multibanco: [String: String]?
        public var naverPay: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.NaverPay?
        public var nzBankAccount: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.NzBankAccount?
        public var oxxo: [String: String]?
        public var p24: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.P24?
        public var payByBank: [String: String]?
        public var payco: [String: String]?
        public var paynow: [String: String]?
        public var paypal: [String: String]?
        public var paypay: [String: String]?
        public var payto: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Payto?
        public var pix: [String: String]?
        public var promptpay: [String: String]?
        public var radarOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.RadarOptions?
        public var revolutPay: [String: String]?
        public var samsungPay: [String: String]?
        public var satispay: [String: String]?
        public var scalapay: [String: String]?
        public var sepaDebit: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.SepaDebit?
        public var sequra: [String: String]?
        public var sofort: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Sofort?
        public var sunbit: [String: String]?
        public var swish: [String: String]?
        public var twint: [String: String]?
        public var upi: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Upi?
        public var usBankAccount: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.UsBankAccount?
        public var wechatPay: [String: String]?
        public var wero: [String: String]?
        public var zip: [String: String]?

        @inline(never)
        public init(
            type: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.TypeValue,
            acssDebit: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.AcssDebit? = nil,
            affirm: [String: String]? = nil,
            afterpayClearpay: [String: String]? = nil,
            alipay: [String: String]? = nil,
            allowRedisplay: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.AllowRedisplay? = nil,
            alma: [String: String]? = nil,
            amazonPay: [String: String]? = nil,
            auBecsDebit: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.AuBecsDebit? = nil,
            bacsDebit: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.BacsDebit? = nil,
            bancontact: [String: String]? = nil,
            billie: [String: String]? = nil,
            billingDetails: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.BillingDetails? = nil,
            bizum: [String: String]? = nil,
            blik: [String: String]? = nil,
            boleto: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Boleto? = nil,
            cashapp: [String: String]? = nil,
            crypto: [String: String]? = nil,
            customerBalance: [String: String]? = nil,
            eps: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Eps? = nil,
            fpx: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Fpx? = nil,
            giropay: [String: String]? = nil,
            grabpay: [String: String]? = nil,
            ideal: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Ideal? = nil,
            interacPresent: [String: String]? = nil,
            kakaoPay: [String: String]? = nil,
            klarna: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Klarna? = nil,
            konbini: [String: String]? = nil,
            krCard: [String: String]? = nil,
            link: [String: String]? = nil,
            mbWay: [String: String]? = nil,
            metadata: [String: String]? = nil,
            mobilepay: [String: String]? = nil,
            multibanco: [String: String]? = nil,
            naverPay: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.NaverPay? = nil,
            nzBankAccount: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.NzBankAccount? = nil,
            oxxo: [String: String]? = nil,
            p24: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.P24? = nil,
            payByBank: [String: String]? = nil,
            payco: [String: String]? = nil,
            paynow: [String: String]? = nil,
            paypal: [String: String]? = nil,
            paypay: [String: String]? = nil,
            payto: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Payto? = nil,
            pix: [String: String]? = nil,
            promptpay: [String: String]? = nil,
            radarOptions: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.RadarOptions? = nil,
            revolutPay: [String: String]? = nil,
            samsungPay: [String: String]? = nil,
            satispay: [String: String]? = nil,
            scalapay: [String: String]? = nil,
            sepaDebit: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.SepaDebit? = nil,
            sequra: [String: String]? = nil,
            sofort: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Sofort? = nil,
            sunbit: [String: String]? = nil,
            swish: [String: String]? = nil,
            twint: [String: String]? = nil,
            upi: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.Upi? = nil,
            usBankAccount: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData.UsBankAccount? = nil,
            wechatPay: [String: String]? = nil,
            wero: [String: String]? = nil,
            zip: [String: String]? = nil
        ) {
            self.type = type
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.allowRedisplay = allowRedisplay
            self.alma = alma
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.billingDetails = billingDetails
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.grabpay = grabpay
            self.ideal = ideal
            self.interacPresent = interacPresent
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mbWay = mbWay
            self.metadata = metadata
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.oxxo = oxxo
            self.p24 = p24
            self.payByBank = payByBank
            self.payco = payco
            self.paynow = paynow
            self.paypal = paypal
            self.paypay = paypay
            self.payto = payto
            self.pix = pix
            self.promptpay = promptpay
            self.radarOptions = radarOptions
            self.revolutPay = revolutPay
            self.samsungPay = samsungPay
            self.satispay = satispay
            self.scalapay = scalapay
            self.sepaDebit = sepaDebit
            self.sequra = sequra
            self.sofort = sofort
            self.sunbit = sunbit
            self.swish = swish
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
            self.wero = wero
            self.zip = zip
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var acssDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit>?
        public var affirm: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Affirm>?
        public var afterpayClearpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AfterpayClearpay>?
        public var alipay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Alipay>?
        public var alma: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Alma>?
        public var amazonPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AmazonPay>?
        public var auBecsDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AuBecsDebit>?
        public var bacsDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.BacsDebit>?
        public var bancontact: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Bancontact>?
        public var billie: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Billie>?
        public var bizum: Stripe.Change<[String: String]>?
        public var blik: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Blik>?
        public var boleto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Boleto>?
        public var card: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card>?
        public var cardPresent: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CardPresent>?
        public var cashapp: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Cashapp>?
        public var crypto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Crypto>?
        public var customerBalance: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance>?
        public var eps: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Eps>?
        public var fpx: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Fpx>?
        public var giropay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Giropay>?
        public var grabpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Grabpay>?
        public var ideal: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Ideal>?
        public var interacPresent: Stripe.Change<[String: String]>?
        public var kakaoPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.KakaoPay>?
        public var klarna: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna>?
        public var konbini: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Konbini>?
        public var krCard: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.KrCard>?
        public var link: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Link>?
        public var mbWay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.MbWay>?
        public var mobilepay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Mobilepay>?
        public var multibanco: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Multibanco>?
        public var naverPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.NaverPay>?
        public var nzBankAccount: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.NzBankAccount>?
        public var oxxo: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Oxxo>?
        public var p24: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.P24>?
        public var payByBank: Stripe.Change<[String: String]>?
        public var payco: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payco>?
        public var paynow: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Paynow>?
        public var paypal: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Paypal>?
        public var paypay: Stripe.Change<[String: String]>?
        public var payto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto>?
        public var pix: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix>?
        public var promptpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Promptpay>?
        public var revolutPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.RevolutPay>?
        public var samsungPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.SamsungPay>?
        public var satispay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Satispay>?
        public var scalapay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Scalapay>?
        public var sepaDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.SepaDebit>?
        public var sequra: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sequra>?
        public var sofort: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sofort>?
        public var sunbit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sunbit>?
        public var swish: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Swish>?
        public var twint: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Twint>?
        public var upi: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Upi>?
        public var usBankAccount: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount>?
        public var wechatPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.WechatPay>?
        public var wero: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Wero>?
        public var zip: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Zip>?

        @inline(never)
        public init(
            acssDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AcssDebit>? = nil,
            affirm: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Affirm>? = nil,
            afterpayClearpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AfterpayClearpay>? = nil,
            alipay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Alipay>? = nil,
            alma: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Alma>? = nil,
            amazonPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AmazonPay>? = nil,
            auBecsDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.AuBecsDebit>? = nil,
            bacsDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.BacsDebit>? = nil,
            bancontact: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Bancontact>? = nil,
            billie: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Billie>? = nil,
            bizum: Stripe.Change<[String: String]>? = nil,
            blik: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Blik>? = nil,
            boleto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Boleto>? = nil,
            card: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Card>? = nil,
            cardPresent: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CardPresent>? = nil,
            cashapp: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Cashapp>? = nil,
            crypto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Crypto>? = nil,
            customerBalance: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.CustomerBalance>? = nil,
            eps: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Eps>? = nil,
            fpx: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Fpx>? = nil,
            giropay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Giropay>? = nil,
            grabpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Grabpay>? = nil,
            ideal: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Ideal>? = nil,
            interacPresent: Stripe.Change<[String: String]>? = nil,
            kakaoPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.KakaoPay>? = nil,
            klarna: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Klarna>? = nil,
            konbini: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Konbini>? = nil,
            krCard: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.KrCard>? = nil,
            link: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Link>? = nil,
            mbWay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.MbWay>? = nil,
            mobilepay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Mobilepay>? = nil,
            multibanco: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Multibanco>? = nil,
            naverPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.NaverPay>? = nil,
            nzBankAccount: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.NzBankAccount>? = nil,
            oxxo: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Oxxo>? = nil,
            p24: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.P24>? = nil,
            payByBank: Stripe.Change<[String: String]>? = nil,
            payco: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payco>? = nil,
            paynow: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Paynow>? = nil,
            paypal: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Paypal>? = nil,
            paypay: Stripe.Change<[String: String]>? = nil,
            payto: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Payto>? = nil,
            pix: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Pix>? = nil,
            promptpay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Promptpay>? = nil,
            revolutPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.RevolutPay>? = nil,
            samsungPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.SamsungPay>? = nil,
            satispay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Satispay>? = nil,
            scalapay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Scalapay>? = nil,
            sepaDebit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.SepaDebit>? = nil,
            sequra: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sequra>? = nil,
            sofort: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sofort>? = nil,
            sunbit: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Sunbit>? = nil,
            swish: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Swish>? = nil,
            twint: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Twint>? = nil,
            upi: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Upi>? = nil,
            usBankAccount: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.UsBankAccount>? = nil,
            wechatPay: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.WechatPay>? = nil,
            wero: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Wero>? = nil,
            zip: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions.Zip>? = nil
        ) {
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.alma = alma
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cardPresent = cardPresent
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.grabpay = grabpay
            self.ideal = ideal
            self.interacPresent = interacPresent
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mbWay = mbWay
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.oxxo = oxxo
            self.p24 = p24
            self.payByBank = payByBank
            self.payco = payco
            self.paynow = paynow
            self.paypal = paypal
            self.paypay = paypay
            self.payto = payto
            self.pix = pix
            self.promptpay = promptpay
            self.revolutPay = revolutPay
            self.samsungPay = samsungPay
            self.satispay = satispay
            self.scalapay = scalapay
            self.sepaDebit = sepaDebit
            self.sequra = sequra
            self.sofort = sofort
            self.sunbit = sunbit
            self.swish = swish
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
            self.wero = wero
            self.zip = zip
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm {
    @Form(keys: .snake)
    public struct RadarOptions: Hashable, Sendable, Form.Coded {
        public var isFreeTrial: Bool?
        public var referrer: Stripe.Change<String>?
        public var session: String?

        public init(isFreeTrial: Bool? = nil, referrer: Stripe.Change<String>? = nil, session: String? = nil) {
            self.isFreeTrial = isFreeTrial
            self.referrer = referrer
            self.session = session
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts5.PaymentIntents.Request.Confirm {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts5.PaymentIntents.Request.Confirm.Shipping.Address
        public var name: String
        public var carrier: String?
        public var phone: String?
        public var trackingNumber: String?

        public init(address: StripeContracts5.PaymentIntents.Request.Confirm.Shipping.Address, name: String, carrier: String? = nil, phone: String? = nil, trackingNumber: String? = nil) {
            self.address = address
            self.name = name
            self.carrier = carrier
            self.phone = phone
            self.trackingNumber = trackingNumber
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorizationHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorizationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions.Paypal {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case digitalGoods = "digital_goods"
        case donation
        case physicalGoods = "physical_goods"
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var commodityCode: String?

        public init(commodityCode: String? = nil) {
            self.commodityCode = commodityCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CardPresent: Hashable, Sendable, Form.Coded {
        public var commodityCode: String?

        public init(commodityCode: String? = nil) {
            self.commodityCode = commodityCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var imageUrl: String?
        public var productUrl: String?
        public var reference: String?
        public var subscriptionReference: String?

        public init(imageUrl: String? = nil, productUrl: String? = nil, reference: String? = nil, subscriptionReference: String? = nil) {
            self.imageUrl = imageUrl
            self.productUrl = productUrl
            self.reference = reference
            self.subscriptionReference = subscriptionReference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var category: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category?
        public var description: String?
        public var soldBy: String?

        public init(
            category: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions.Paypal.Category? = nil,
            description: String? = nil,
            soldBy: String? = nil
        ) {
            self.category = category
            self.description = description
            self.soldBy = soldBy
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var card: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions.Card?
        public var cardPresent: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions.CardPresent?
        public var klarna: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions.Klarna?
        public var paypal: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions.Paypal?

        public init(
            card: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions.Card? = nil,
            cardPresent: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions.CardPresent? = nil,
            klarna: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions.Klarna? = nil,
            paypal: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions.Paypal? = nil
        ) {
            self.card = card
            self.cardPresent = cardPresent
            self.klarna = klarna
            self.paypal = paypal
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var totalTaxAmount: Int64

        public init(totalTaxAmount: Int64) {
            self.totalTaxAmount = totalTaxAmount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var productName: String
        public var quantity: Int64
        public var unitCost: Int64
        public var discountAmount: Int64?
        public var paymentMethodOptions: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions?
        public var productCode: String?
        public var tax: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.Tax?
        public var unitOfMeasure: String?

        public init(
            productName: String,
            quantity: Int64,
            unitCost: Int64,
            discountAmount: Int64? = nil,
            paymentMethodOptions: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.PaymentMethodOptions? = nil,
            productCode: String? = nil,
            tax: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems.Tax? = nil,
            unitOfMeasure: String? = nil
        ) {
            self.productName = productName
            self.quantity = quantity
            self.unitCost = unitCost
            self.discountAmount = discountAmount
            self.paymentMethodOptions = paymentMethodOptions
            self.productCode = productCode
            self.tax = tax
            self.unitOfMeasure = unitOfMeasure
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var amount: Stripe.Change<Int64>?
        public var fromPostalCode: Stripe.Change<String>?
        public var toPostalCode: Stripe.Change<String>?

        public init(amount: Stripe.Change<Int64>? = nil, fromPostalCode: Stripe.Change<String>? = nil, toPostalCode: Stripe.Change<String>? = nil) {
            self.amount = amount
            self.fromPostalCode = fromPostalCode
            self.toPostalCode = toPostalCode
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var totalTaxAmount: Int64

        public init(totalTaxAmount: Int64) {
            self.totalTaxAmount = totalTaxAmount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization.Hooks.Inputs {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var calculation: Stripe.Change<String>

        public init(calculation: Stripe.Change<String>) {
            self.calculation = calculation
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization.Hooks {
    @Form(keys: .snake)
    public struct Inputs: Hashable, Sendable, Form.Coded {
        public var tax: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.Hooks.Inputs.Tax?

        public init(tax: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.Hooks.Inputs.Tax? = nil) {
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization {
    @Form(keys: .snake)
    public struct AmountDetails: Hashable, Sendable, Form.Coded {
        public var discountAmount: Stripe.Change<Int64>?
        public var enforceArithmeticValidation: Bool?
        public var lineItems: Stripe.Change<[StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems]>?
        public var shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.Shipping>?
        public var tax: Stripe.Change<StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.Tax>?

        public init(
            discountAmount: Stripe.Change<Int64>? = nil,
            enforceArithmeticValidation: Bool? = nil,
            lineItems: Stripe.Change<[StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.LineItems]>? = nil,
            shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.Shipping>? = nil,
            tax: Stripe.Change<StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails.Tax>? = nil
        ) {
            self.discountAmount = discountAmount
            self.enforceArithmeticValidation = enforceArithmeticValidation
            self.lineItems = lineItems
            self.shipping = shipping
            self.tax = tax
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization {
    @Form(keys: .snake)
    public struct Hooks: Hashable, Sendable, Form.Coded {
        public var inputs: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.Hooks.Inputs?

        public init(inputs: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.Hooks.Inputs? = nil) {
            self.inputs = inputs
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization {
    @Form(keys: .snake)
    public struct PaymentDetails: Hashable, Sendable, Form.Coded {
        public var customerReference: Stripe.Change<String>?
        public var orderReference: Stripe.Change<String>?

        public init(customerReference: Stripe.Change<String>? = nil, orderReference: Stripe.Change<String>? = nil) {
            self.customerReference = customerReference
            self.orderReference = orderReference
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.IncrementAuthorization {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var amount: Int64?

        public init(amount: Int64? = nil) {
            self.amount = amount
        }
    }
}

extension StripeContracts5.PaymentIntents.Request.VerifyMicrodepositsHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.PaymentIntents.Request.VerifyMicrodepositsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
