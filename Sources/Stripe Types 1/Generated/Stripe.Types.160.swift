public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceRenderingPdf: Hashable, Sendable, JSON.Coded {
        public var pageSize: Stripe.InvoiceRenderingPdf.PageSize?

        public init(pageSize: Stripe.InvoiceRenderingPdf.PageSize? = nil) {
            self.pageSize = pageSize
        }
    }
}

extension Stripe.InvoiceRenderingPdf.PageSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "a4": .a4
            case "auto": .auto
            case "letter": .letter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a4: "a4"
        case .auto: "auto"
        case .letter: "letter"
        case .other(let value): value
        }
    }
}

extension Stripe.InvoiceRenderingPdf {
    public enum PageSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a4
        case auto
        case letter
        case other(String)
    }
}
