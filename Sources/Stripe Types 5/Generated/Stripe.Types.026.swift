public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConfiguration: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var livemode: Bool
        public let object: Stripe.TerminalConfiguration.Object
        public var bbposWisepad3: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?
        public var bbposWiseposE: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?
        public var cellular: Stripe.TerminalConfigurationConfigurationResourceCellularConfig?
        public var isAccountDefault: Bool?
        public var name: String?
        public var offline: Stripe.TerminalConfigurationConfigurationResourceOfflineConfig?
        public var readerSecurity: Stripe.TerminalConfigurationConfigurationResourceReaderSecurityConfig?
        public var rebootWindow: Stripe.TerminalConfigurationConfigurationResourceRebootWindow?
        public var stripeS700: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?
        public var stripeS710: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?
        public var stripeT600: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?
        public var tipping: Stripe.TerminalConfigurationConfigurationResourceTipping?
        public var verifoneM425: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?
        public var verifoneP400: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?
        public var verifoneP630: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?
        public var verifoneUx700: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?
        public var verifoneV660p: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?
        public var wifi: Stripe.TerminalConfigurationConfigurationResourceWifiConfig?

        @inline(never)
        public init(
            id: String,
            livemode: Bool,
            bbposWisepad3: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig? = nil,
            bbposWiseposE: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig? = nil,
            cellular: Stripe.TerminalConfigurationConfigurationResourceCellularConfig? = nil,
            isAccountDefault: Bool? = nil,
            name: String? = nil,
            offline: Stripe.TerminalConfigurationConfigurationResourceOfflineConfig? = nil,
            readerSecurity: Stripe.TerminalConfigurationConfigurationResourceReaderSecurityConfig? = nil,
            rebootWindow: Stripe.TerminalConfigurationConfigurationResourceRebootWindow? = nil,
            stripeS700: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig? = nil,
            stripeS710: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig? = nil,
            stripeT600: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig? = nil,
            tipping: Stripe.TerminalConfigurationConfigurationResourceTipping? = nil,
            verifoneM425: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig? = nil,
            verifoneP400: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig? = nil,
            verifoneP630: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig? = nil,
            verifoneUx700: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig? = nil,
            verifoneV660p: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig? = nil,
            wifi: Stripe.TerminalConfigurationConfigurationResourceWifiConfig? = nil
        ) {
            self.id = id
            self.livemode = livemode
            self.bbposWisepad3 = bbposWisepad3
            self.bbposWiseposE = bbposWiseposE
            self.cellular = cellular
            self.isAccountDefault = isAccountDefault
            self.name = name
            self.offline = offline
            self.readerSecurity = readerSecurity
            self.rebootWindow = rebootWindow
            self.stripeS700 = stripeS700
            self.stripeS710 = stripeS710
            self.stripeT600 = stripeT600
            self.tipping = tipping
            self.verifoneM425 = verifoneM425
            self.verifoneP400 = verifoneP400
            self.verifoneP630 = verifoneP630
            self.verifoneUx700 = verifoneUx700
            self.verifoneV660p = verifoneV660p
            self.wifi = wifi
            self.object = .terminalConfiguration
        }

        private init(
            id: String,
            livemode: Bool,
            object: Stripe.TerminalConfiguration.Object,
            bbposWisepad3: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?,
            bbposWiseposE: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?,
            cellular: Stripe.TerminalConfigurationConfigurationResourceCellularConfig?,
            isAccountDefault: Bool?,
            name: String?,
            offline: Stripe.TerminalConfigurationConfigurationResourceOfflineConfig?,
            readerSecurity: Stripe.TerminalConfigurationConfigurationResourceReaderSecurityConfig?,
            rebootWindow: Stripe.TerminalConfigurationConfigurationResourceRebootWindow?,
            stripeS700: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?,
            stripeS710: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?,
            stripeT600: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?,
            tipping: Stripe.TerminalConfigurationConfigurationResourceTipping?,
            verifoneM425: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?,
            verifoneP400: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?,
            verifoneP630: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?,
            verifoneUx700: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?,
            verifoneV660p: Stripe.TerminalConfigurationConfigurationResourceDeviceTypeSpecificConfig?,
            wifi: Stripe.TerminalConfigurationConfigurationResourceWifiConfig?
        ) {
            self.id = id
            self.livemode = livemode
            self.object = object
            self.bbposWisepad3 = bbposWisepad3
            self.bbposWiseposE = bbposWiseposE
            self.cellular = cellular
            self.isAccountDefault = isAccountDefault
            self.name = name
            self.offline = offline
            self.readerSecurity = readerSecurity
            self.rebootWindow = rebootWindow
            self.stripeS700 = stripeS700
            self.stripeS710 = stripeS710
            self.stripeT600 = stripeT600
            self.tipping = tipping
            self.verifoneM425 = verifoneM425
            self.verifoneP400 = verifoneP400
            self.verifoneP630 = verifoneP630
            self.verifoneUx700 = verifoneUx700
            self.verifoneV660p = verifoneV660p
            self.wifi = wifi
        }
    }
}

extension Stripe.TerminalConfiguration.Object {
    public var description: String { rawValue }
}

extension Stripe.TerminalConfiguration {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalConfiguration = "terminal.configuration"
    }
}
