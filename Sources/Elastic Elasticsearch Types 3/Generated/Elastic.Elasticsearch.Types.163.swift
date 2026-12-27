public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum SearchSourceFilter: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.SearchSourceFilter.Full)
        indirect case any(Elastic.Elasticsearch.Fields)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SearchSourceFilter {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .full(try Elastic.Elasticsearch.SearchSourceFilter.Full.coder.parse(json: json)) }
                if json.isString || json.isArray { return .any(try Elastic.Elasticsearch.Fields.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.SearchSourceFilter.Full.coder.json(value)
                case .any(let value): try Elastic.Elasticsearch.Fields.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SearchSourceFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var excludeVectors: Bool?
        public var excludes: Elastic.Elasticsearch.Fields?
        public var includes: Elastic.Elasticsearch.Fields?

        public init(excludeVectors: Bool? = nil, excludes: Elastic.Elasticsearch.Fields? = nil, includes: Elastic.Elasticsearch.Fields? = nil) {
            self.excludeVectors = excludeVectors
            self.excludes = excludes
            self.includes = includes
        }
    }
}
