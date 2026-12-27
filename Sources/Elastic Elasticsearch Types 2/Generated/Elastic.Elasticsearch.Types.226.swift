public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum AggregationsTermsInclude: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        indirect case aggregationsTermsPartition(Elastic.Elasticsearch.AggregationsTermsPartition)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsTermsInclude {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["num_partitions", "partition"]) {
                    return .aggregationsTermsPartition(try Elastic.Elasticsearch.AggregationsTermsPartition.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .aggregationsTermsPartition(let value): try Elastic.Elasticsearch.AggregationsTermsPartition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
