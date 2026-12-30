import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.Invoices {
    public static func holding(_ invoices: [Stripe.Invoice] = []) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        let owner: @Sendable (Stripe.Invoice) -> String? = { $0.parent?.subscriptionDetails?.subscription.id ?? $0.subscription?.id }
        held = Self(
            answering: Interface::Interface.Replaced(held, List.self) { input throws(Stripe.Failure) in
                let query = input.query
                let found = invoices.filter { invoice in
                    (query.customer == nil || invoice.customer.id == query.customer)
                        && (query.subscription == nil || owner(invoice) == query.subscription)
                        && (query.status == nil || invoice.status?.description == query.status?.description)
                }
                let page = found.page(after: query.startingAfter, limit: query.limit)
                return .init(data: page.data, hasMore: page.hasMore, url: "/v1/invoices")
            }
        )
        held = Self(answering: Interface::Interface.Replaced(held, Get.self) { input throws(Stripe.Failure) in try invoices.held(input.invoice, "invoice") })
        held.createPreview = CreatePreview(
            answering: Interface::Interface.Replaced(held.createPreview, CreatePreview.Create.self) { input throws(Stripe.Failure) in
                let preview = input.request
                let open = invoices.first { invoice in
                    (invoice.status == .draft || invoice.status == .open)
                        && (preview.subscription == nil || owner(invoice) == preview.subscription)
                        && (preview.customer == nil || invoice.customer.id == preview.customer)
                }
                guard let open else {
                    throw .refused(.init(type: .invalidRequestError, code: "invoice_upcoming_none", message: "No upcoming invoices"), .notFound)
                }
                return open
            }
        )
        held = Self(
            answering: Interface::Interface.Replaced(held, Pay.self) { input throws(Stripe.Failure) in
                var invoice = try invoices.held(input.invoice, "invoice")
                guard invoice.status == .open else {
                    throw .refused(.init(type: .invalidRequestError, code: "invoice_not_open", message: "Invoice is not open"), .badRequest)
                }
                invoice.status = .paid
                invoice.amountPaid = invoice.amountDue
                return invoice
            }
        )
        return held
    }
}
