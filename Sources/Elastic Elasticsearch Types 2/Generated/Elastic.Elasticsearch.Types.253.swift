public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsTopMetrics: Hashable, Sendable, JSON.Coded {
        public var sort: [Elastic.Elasticsearch.AggregationsTopMetrics.Sort]
        public var metrics: [String: Elastic.Elasticsearch.AggregationsTopMetrics.Metrics]

        public init(sort: [Elastic.Elasticsearch.AggregationsTopMetrics.Sort], metrics: [String: Elastic.Elasticsearch.AggregationsTopMetrics.Metrics]) {
            self.sort = sort
            self.metrics = metrics
        }
    }
}

extension Elastic.Elasticsearch.AggregationsTopMetrics.Sort {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber || json.isString || json.isBool { return .any(try Elastic.Elasticsearch.FieldValue.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.FieldValue.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsTopMetrics.Metrics {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber || json.isString || json.isBool { return .any(try Elastic.Elasticsearch.FieldValue.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.FieldValue.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsTopMetrics {
    public enum Sort: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.FieldValue)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsTopMetrics {
    public enum Metrics: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.FieldValue)
        indirect case text(String)
        case other(JSON)
    }
}
