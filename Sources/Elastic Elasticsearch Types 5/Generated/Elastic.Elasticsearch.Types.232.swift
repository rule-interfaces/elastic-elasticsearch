public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum AggregationsBucketsGeoHashGridBucket: Hashable, Sendable, JSON.Coded {
        indirect case object([String: Elastic.Elasticsearch.AggregationsGeoHashGridBucket])
        indirect case list([Elastic.Elasticsearch.AggregationsGeoHashGridBucket])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsBucketsGeoHashGridBucket {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.Dictionary(Elastic.Elasticsearch.AggregationsGeoHashGridBucket.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.AggregationsGeoHashGridBucket.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(Elastic.Elasticsearch.AggregationsGeoHashGridBucket.coder).json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.AggregationsGeoHashGridBucket.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
