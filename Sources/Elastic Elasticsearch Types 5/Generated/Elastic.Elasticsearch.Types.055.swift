public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsPercentileRanksAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var script: Elastic.Elasticsearch.Script?
        public var format: String?
        public var keyed: Bool?
        public var values: Elastic.Elasticsearch.AggregationsPercentileRanksAggregation.Values?
        public var hdr: Elastic.Elasticsearch.AggregationsHdrMethod?
        public var tdigest: Elastic.Elasticsearch.AggregationsTDigest?

        public init(
            field: String? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissing? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            format: String? = nil,
            keyed: Bool? = nil,
            values: Elastic.Elasticsearch.AggregationsPercentileRanksAggregation.Values? = nil,
            hdr: Elastic.Elasticsearch.AggregationsHdrMethod? = nil,
            tdigest: Elastic.Elasticsearch.AggregationsTDigest? = nil
        ) {
            self.field = field
            self.missing = missing
            self.script = script
            self.format = format
            self.keyed = keyed
            self.values = values
            self.hdr = hdr
            self.tdigest = tdigest
        }
    }
}

extension Elastic.Elasticsearch.AggregationsPercentileRanksAggregation.Values {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Double.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsPercentileRanksAggregation {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case list([Double])
        indirect case text(String)
        case other(JSON)
    }
}
