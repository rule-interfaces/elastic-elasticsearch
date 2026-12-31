public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingSuggestContext: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var path: String?
        public var precision: Elastic.Elasticsearch.MappingSuggestContext.Precision?

        public init(name: String, type: String, path: String? = nil, precision: Elastic.Elasticsearch.MappingSuggestContext.Precision? = nil) {
            self.name = name
            self.type = type
            self.path = path
            self.precision = precision
        }
    }
}

extension Elastic.Elasticsearch.MappingSuggestContext.Precision {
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

extension Elastic.Elasticsearch.MappingSuggestContext {
    public enum Precision: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}
