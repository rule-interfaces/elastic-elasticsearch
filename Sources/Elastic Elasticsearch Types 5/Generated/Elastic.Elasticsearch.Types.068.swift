public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsTopMetricsAggregation: Hashable, Sendable, JSON.Coded {
        public var metrics: Elastic.Elasticsearch.AggregationsTopMetricsAggregation.Metrics?
        public var size: Int64?
        public var sort: Elastic.Elasticsearch.Sort?

        public init(metrics: Elastic.Elasticsearch.AggregationsTopMetricsAggregation.Metrics? = nil, size: Int64? = nil, sort: Elastic.Elasticsearch.Sort? = nil) {
            self.metrics = metrics
            self.size = size
            self.sort = sort
        }
    }
}

extension Elastic.Elasticsearch.AggregationsTopMetricsAggregation.Metrics {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["field"]) { return .aggregationsTopMetricsValue(try Elastic.Elasticsearch.AggregationsTopMetricsValue.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.AggregationsTopMetricsValue.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aggregationsTopMetricsValue(let value): try Elastic.Elasticsearch.AggregationsTopMetricsValue.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.AggregationsTopMetricsValue.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsTopMetricsAggregation {
    public enum Metrics: Hashable, Sendable, JSON.Coded {
        indirect case aggregationsTopMetricsValue(Elastic.Elasticsearch.AggregationsTopMetricsValue)
        indirect case list([Elastic.Elasticsearch.AggregationsTopMetricsValue])
        case other(JSON)
    }
}
