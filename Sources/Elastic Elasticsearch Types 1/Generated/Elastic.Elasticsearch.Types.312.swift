public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesNumericFielddata: Hashable, Sendable, JSON.Coded {
        public var format: Elastic.Elasticsearch.IndicesNumericFielddata.Format

        public init(format: Elastic.Elasticsearch.IndicesNumericFielddata.Format) {
            self.format = format
        }
    }
}

extension Elastic.Elasticsearch.IndicesNumericFielddata.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "array": .array
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .array: "array"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesNumericFielddata {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case array
        case disabled
        case other(String)
    }
}
