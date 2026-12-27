public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsPercentilesAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var script: Elastic.Elasticsearch.Script?
        public var format: String?
        public var keyed: Bool?
        public var percents: Elastic.Elasticsearch.AggregationsPercentilesAggregation.Percents?
        public var hdr: Elastic.Elasticsearch.AggregationsHdrMethod?
        public var tdigest: Elastic.Elasticsearch.AggregationsTDigest?

        public init(
            field: String? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissing? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            format: String? = nil,
            keyed: Bool? = nil,
            percents: Elastic.Elasticsearch.AggregationsPercentilesAggregation.Percents? = nil,
            hdr: Elastic.Elasticsearch.AggregationsHdrMethod? = nil,
            tdigest: Elastic.Elasticsearch.AggregationsTDigest? = nil
        ) {
            self.field = field
            self.missing = missing
            self.script = script
            self.format = format
            self.keyed = keyed
            self.percents = percents
            self.hdr = hdr
            self.tdigest = tdigest
        }
    }
}

extension Elastic.Elasticsearch.AggregationsPercentilesAggregation.Percents {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(Double.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsPercentilesAggregation {
    public enum Percents: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case list([Double])
        case other(JSON)
    }
}
