public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum SearchCompletionContext: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.SearchCompletionContext.Full)
        indirect case any(Elastic.Elasticsearch.SearchContext)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SearchCompletionContext {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["context"]) { return .full(try Elastic.Elasticsearch.SearchCompletionContext.Full.coder.parse(json: json)) }
                if json.isString || json.isObject || json.isArray { return .any(try Elastic.Elasticsearch.SearchContext.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.SearchCompletionContext.Full.coder.json(value)
                case .any(let value): try Elastic.Elasticsearch.SearchContext.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SearchCompletionContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var context: Elastic.Elasticsearch.SearchContext
        public var boost: Double?
        public var neighbours: [Elastic.Elasticsearch.GeoHashPrecision]?
        public var precision: Elastic.Elasticsearch.GeoHashPrecision?
        public var prefix: Bool?

        public init(
            context: Elastic.Elasticsearch.SearchContext,
            boost: Double? = nil,
            neighbours: [Elastic.Elasticsearch.GeoHashPrecision]? = nil,
            precision: Elastic.Elasticsearch.GeoHashPrecision? = nil,
            prefix: Bool? = nil
        ) {
            self.context = context
            self.boost = boost
            self.neighbours = neighbours
            self.precision = precision
            self.prefix = prefix
        }
    }
}
