public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchFieldCollapse: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var innerHits: Elastic.Elasticsearch.SearchFieldCollapse.InnerHits?
        public var maxConcurrentGroupSearches: Int64?

        public init(field: String, innerHits: Elastic.Elasticsearch.SearchFieldCollapse.InnerHits? = nil, maxConcurrentGroupSearches: Int64? = nil) {
            self.field = field
            self.innerHits = innerHits
            self.maxConcurrentGroupSearches = maxConcurrentGroupSearches
        }
    }
}

extension Elastic.Elasticsearch.SearchFieldCollapse.InnerHits {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .searchInnerHits(try Elastic.Elasticsearch.SearchInnerHits.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.SearchInnerHits.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchInnerHits(let value): try Elastic.Elasticsearch.SearchInnerHits.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.SearchInnerHits.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SearchFieldCollapse {
    public enum InnerHits: Hashable, Sendable, JSON.Coded {
        indirect case searchInnerHits(Elastic.Elasticsearch.SearchInnerHits)
        indirect case list([Elastic.Elasticsearch.SearchInnerHits])
        case other(JSON)
    }
}
