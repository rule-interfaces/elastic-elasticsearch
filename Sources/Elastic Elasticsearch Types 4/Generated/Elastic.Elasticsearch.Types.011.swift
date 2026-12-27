public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchHitsMetadata: Hashable, Sendable, JSON.Coded {
        public var hits: [Elastic.Elasticsearch.SearchHit]
        public var total: Elastic.Elasticsearch.SearchHitsMetadata.Total?
        public var maxScore: Elastic.Elasticsearch.SearchHitsMetadata.MaxScore?

        public init(hits: [Elastic.Elasticsearch.SearchHit], total: Elastic.Elasticsearch.SearchHitsMetadata.Total? = nil, maxScore: Elastic.Elasticsearch.SearchHitsMetadata.MaxScore? = nil) {
            self.hits = hits
            self.total = total
            self.maxScore = maxScore
        }
    }
}

extension Elastic.Elasticsearch.SearchHitsMetadata.Total {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["relation", "value"]) { return .searchTotalHits(try Elastic.Elasticsearch.SearchTotalHits.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchTotalHits(let value): try Elastic.Elasticsearch.SearchTotalHits.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SearchHitsMetadata.MaxScore {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SearchHitsMetadata {
    public enum Total: Hashable, Sendable, JSON.Coded {
        indirect case searchTotalHits(Elastic.Elasticsearch.SearchTotalHits)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SearchHitsMetadata {
    public enum MaxScore: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
