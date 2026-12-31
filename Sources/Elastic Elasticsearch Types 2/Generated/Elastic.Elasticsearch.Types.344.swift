public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchRegexOptions: Hashable, Sendable, JSON.Coded {
        public var flags: Elastic.Elasticsearch.SearchRegexOptions.Flags?
        public var maxDeterminizedStates: Int64?

        public init(flags: Elastic.Elasticsearch.SearchRegexOptions.Flags? = nil, maxDeterminizedStates: Int64? = nil) {
            self.flags = flags
            self.maxDeterminizedStates = maxDeterminizedStates
        }
    }
}

extension Elastic.Elasticsearch.SearchRegexOptions.Flags {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SearchRegexOptions {
    public enum Flags: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}
