#if Traffic
    import Stripe

    extension Stripe.BalanceTransaction {
        var charge: String? {
            switch source {
            case .charge(let charge): charge.id
            case .refund(let refund): refund.charge?.id
            case .dispute(let dispute): dispute.charge.id
            default: nil
            }
        }

        var isSale: Bool { type == .charge || type == .payment }

        var isRefund: Bool { type == .refund || type == .paymentRefund }

        var isManagedPaymentsFee: Bool {
            charge == nil && type == .stripeFee && description?.hasPrefix("Managed Payments") == true
        }
    }
#endif
