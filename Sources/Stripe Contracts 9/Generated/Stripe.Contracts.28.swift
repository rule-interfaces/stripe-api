public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts9.TestHelpers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Treasury: Treasury.Interface, Sendable {
        public protocol Interface {
            var inboundTransfers: StripeContracts9.TestHelpers.Treasury.InboundTransfers { get }
            var outboundPayments: StripeContracts9.TestHelpers.Treasury.OutboundPayments { get }
            var outboundTransfers: StripeContracts9.TestHelpers.Treasury.OutboundTransfers { get }
            var receivedCredits: StripeContracts9.TestHelpers.Treasury.ReceivedCredits { get }
            var receivedDebits: StripeContracts9.TestHelpers.Treasury.ReceivedDebits { get }
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury: HTTP.Interface {}
