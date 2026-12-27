import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum QueryDslTermQuery: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.QueryDslTermQuery.Full)
        indirect case any(Elastic.Elasticsearch.FieldValue)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslTermQuery {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) { return .full(try Elastic.Elasticsearch.QueryDslTermQuery.Full.coder.parse(json: json)) }
                if json.isNumber || json.isString || json.isBool { return .any(try Elastic.Elasticsearch.FieldValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.QueryDslTermQuery.Full.coder.json(value)
                case .any(let value): try Elastic.Elasticsearch.FieldValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslTermQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var value: Elastic.Elasticsearch.FieldValue
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var caseInsensitive: Bool?

        public init(value: Elastic.Elasticsearch.FieldValue, boost: Double? = nil, name: String? = nil, caseInsensitive: Bool? = nil) {
            self.value = value
            self.boost = boost
            self.name = name
            self.caseInsensitive = caseInsensitive
        }
    }
}
