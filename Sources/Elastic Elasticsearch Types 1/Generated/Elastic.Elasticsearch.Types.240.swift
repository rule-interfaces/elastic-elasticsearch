public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisDelimitedPayloadTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisDelimitedPayloadTokenFilter.TypeValue
        public var version: String?
        public var delimiter: String?
        public var encoding: Elastic.Elasticsearch.AnalysisDelimitedPayloadTokenFilter.Encoding?

        public init(version: String? = nil, delimiter: String? = nil, encoding: Elastic.Elasticsearch.AnalysisDelimitedPayloadTokenFilter.Encoding? = nil) {
            self.version = version
            self.delimiter = delimiter
            self.encoding = encoding
            self.type = .delimitedPayload
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisDelimitedPayloadTokenFilter.TypeValue,
            version: String?,
            delimiter: String?,
            encoding: Elastic.Elasticsearch.AnalysisDelimitedPayloadTokenFilter.Encoding?
        ) {
            self.type = type
            self.version = version
            self.delimiter = delimiter
            self.encoding = encoding
        }
    }
}

extension Elastic.Elasticsearch.AnalysisDelimitedPayloadTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisDelimitedPayloadTokenFilter.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "int": .int
            case "float": .float
            case "identity": .identity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .int: "int"
        case .float: "float"
        case .identity: "identity"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisDelimitedPayloadTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case delimitedPayload = "delimited_payload"
    }
}

extension Elastic.Elasticsearch.AnalysisDelimitedPayloadTokenFilter {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case int
        case float
        case identity
        case other(String)
    }
}
