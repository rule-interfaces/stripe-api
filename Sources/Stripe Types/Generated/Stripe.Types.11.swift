public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReader: Hashable, Sendable, JSON.Coded {
        public var deviceType: Stripe.TerminalReader.DeviceType
        public var id: String
        public var label: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.TerminalReader.Object
        public var serialNumber: String
        public var action: Stripe.TerminalReaderReaderResourceReaderAction?
        public var deploymentDetails: Stripe.TerminalReaderReaderResourceDeploymentDetails?
        public var deviceDeployGroup: Stripe.Expandable<Stripe.TerminalDeviceDeployGroup>?
        public var deviceSwVersion: String?
        public var ipAddress: String?
        public var lastReportedAt: Int64?
        public var lastSeenAt: Int64?
        public var location: Stripe.Expandable<Stripe.TerminalLocation>?
        public var software: Stripe.TerminalReaderReaderResourceSoftware?
        public var status: Stripe.TerminalReader.Status?

        @inline(never)
        public init(
            deviceType: Stripe.TerminalReader.DeviceType,
            id: String,
            label: String,
            livemode: Bool,
            metadata: [String: String],
            serialNumber: String,
            action: Stripe.TerminalReaderReaderResourceReaderAction? = nil,
            deploymentDetails: Stripe.TerminalReaderReaderResourceDeploymentDetails? = nil,
            deviceDeployGroup: Stripe.Expandable<Stripe.TerminalDeviceDeployGroup>? = nil,
            deviceSwVersion: String? = nil,
            ipAddress: String? = nil,
            lastReportedAt: Int64? = nil,
            lastSeenAt: Int64? = nil,
            location: Stripe.Expandable<Stripe.TerminalLocation>? = nil,
            software: Stripe.TerminalReaderReaderResourceSoftware? = nil,
            status: Stripe.TerminalReader.Status? = nil
        ) {
            self.deviceType = deviceType
            self.id = id
            self.label = label
            self.livemode = livemode
            self.metadata = metadata
            self.serialNumber = serialNumber
            self.action = action
            self.deploymentDetails = deploymentDetails
            self.deviceDeployGroup = deviceDeployGroup
            self.deviceSwVersion = deviceSwVersion
            self.ipAddress = ipAddress
            self.lastReportedAt = lastReportedAt
            self.lastSeenAt = lastSeenAt
            self.location = location
            self.software = software
            self.status = status
            self.object = .terminalReader
        }

        private init(
            deviceType: Stripe.TerminalReader.DeviceType,
            id: String,
            label: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.TerminalReader.Object,
            serialNumber: String,
            action: Stripe.TerminalReaderReaderResourceReaderAction?,
            deploymentDetails: Stripe.TerminalReaderReaderResourceDeploymentDetails?,
            deviceDeployGroup: Stripe.Expandable<Stripe.TerminalDeviceDeployGroup>?,
            deviceSwVersion: String?,
            ipAddress: String?,
            lastReportedAt: Int64?,
            lastSeenAt: Int64?,
            location: Stripe.Expandable<Stripe.TerminalLocation>?,
            software: Stripe.TerminalReaderReaderResourceSoftware?,
            status: Stripe.TerminalReader.Status?
        ) {
            self.deviceType = deviceType
            self.id = id
            self.label = label
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.serialNumber = serialNumber
            self.action = action
            self.deploymentDetails = deploymentDetails
            self.deviceDeployGroup = deviceDeployGroup
            self.deviceSwVersion = deviceSwVersion
            self.ipAddress = ipAddress
            self.lastReportedAt = lastReportedAt
            self.lastSeenAt = lastSeenAt
            self.location = location
            self.software = software
            self.status = status
        }
    }
}

extension Stripe.TerminalReader.DeviceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bbpos_chipper2x": .bbposChipper2x
            case "bbpos_wisepad3": .bbposWisepad3
            case "bbpos_wisepos_e": .bbposWiseposE
            case "mobile_phone_reader": .mobilePhoneReader
            case "simulated_stripe_s700": .simulatedStripeS700
            case "simulated_stripe_s710": .simulatedStripeS710
            case "simulated_stripe_t600": .simulatedStripeT600
            case "simulated_verifone_m425": .simulatedVerifoneM425
            case "simulated_verifone_p630": .simulatedVerifoneP630
            case "simulated_verifone_ux700": .simulatedVerifoneUx700
            case "simulated_verifone_v660p": .simulatedVerifoneV660p
            case "simulated_wisepos_e": .simulatedWiseposE
            case "stripe_m2": .stripeM2
            case "stripe_s700": .stripeS700
            case "stripe_s700_devkit": .stripeS700Devkit
            case "stripe_s710": .stripeS710
            case "stripe_s710_devkit": .stripeS710Devkit
            case "stripe_t600": .stripeT600
            case "stripe_t600_devkit": .stripeT600Devkit
            case "verifone_P400": .verifoneP400
            case "verifone_m425": .verifoneM425
            case "verifone_p630": .verifoneP630
            case "verifone_ux700": .verifoneUx700
            case "verifone_ux700_devkit": .verifoneUx700Devkit
            case "verifone_v660p": .verifoneV660p
            case "verifone_v660p_devkit": .verifoneV660pDevkit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bbposChipper2x: "bbpos_chipper2x"
        case .bbposWisepad3: "bbpos_wisepad3"
        case .bbposWiseposE: "bbpos_wisepos_e"
        case .mobilePhoneReader: "mobile_phone_reader"
        case .simulatedStripeS700: "simulated_stripe_s700"
        case .simulatedStripeS710: "simulated_stripe_s710"
        case .simulatedStripeT600: "simulated_stripe_t600"
        case .simulatedVerifoneM425: "simulated_verifone_m425"
        case .simulatedVerifoneP630: "simulated_verifone_p630"
        case .simulatedVerifoneUx700: "simulated_verifone_ux700"
        case .simulatedVerifoneV660p: "simulated_verifone_v660p"
        case .simulatedWiseposE: "simulated_wisepos_e"
        case .stripeM2: "stripe_m2"
        case .stripeS700: "stripe_s700"
        case .stripeS700Devkit: "stripe_s700_devkit"
        case .stripeS710: "stripe_s710"
        case .stripeS710Devkit: "stripe_s710_devkit"
        case .stripeT600: "stripe_t600"
        case .stripeT600Devkit: "stripe_t600_devkit"
        case .verifoneP400: "verifone_P400"
        case .verifoneM425: "verifone_m425"
        case .verifoneP630: "verifone_p630"
        case .verifoneUx700: "verifone_ux700"
        case .verifoneUx700Devkit: "verifone_ux700_devkit"
        case .verifoneV660p: "verifone_v660p"
        case .verifoneV660pDevkit: "verifone_v660p_devkit"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalReader.Object {
    public var description: String { rawValue }
}

extension Stripe.TerminalReader.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "offline": .offline
            case "online": .online
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .offline: "offline"
        case .online: "online"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalReader {
    public enum DeviceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bbposChipper2x
        case bbposWisepad3
        case bbposWiseposE
        case mobilePhoneReader
        case simulatedStripeS700
        case simulatedStripeS710
        case simulatedStripeT600
        case simulatedVerifoneM425
        case simulatedVerifoneP630
        case simulatedVerifoneUx700
        case simulatedVerifoneV660p
        case simulatedWiseposE
        case stripeM2
        case stripeS700
        case stripeS700Devkit
        case stripeS710
        case stripeS710Devkit
        case stripeT600
        case stripeT600Devkit
        case verifoneP400
        case verifoneM425
        case verifoneP630
        case verifoneUx700
        case verifoneUx700Devkit
        case verifoneV660p
        case verifoneV660pDevkit
        case other(String)
    }
}

extension Stripe.TerminalReader {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalReader = "terminal.reader"
    }
}

extension Stripe.TerminalReader {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case offline
        case online
        case other(String)
    }
}
