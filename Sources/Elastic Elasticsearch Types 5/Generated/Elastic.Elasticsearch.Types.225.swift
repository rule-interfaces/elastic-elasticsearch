public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum AggregationsBucketsVariableWidthHistogramBucket: Hashable, Sendable, JSON.Coded {
        indirect case object([String: Elastic.Elasticsearch.AggregationsVariableWidthHistogramBucket])
        indirect case list([Elastic.Elasticsearch.AggregationsVariableWidthHistogramBucket])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsBucketsVariableWidthHistogramBucket {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.Dictionary(Elastic.Elasticsearch.AggregationsVariableWidthHistogramBucket.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.AggregationsVariableWidthHistogramBucket.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(Elastic.Elasticsearch.AggregationsVariableWidthHistogramBucket.coder).json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.AggregationsVariableWidthHistogramBucket.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
