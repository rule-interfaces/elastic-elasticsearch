public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsAutoDateHistogramAggregation: Hashable, Sendable, JSON.Coded {
        public var buckets: Int64?
        public var field: String?
        public var format: String?
        public var minimumInterval: Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregation.MinimumInterval?
        public var missing: Elastic.Elasticsearch.DateTime?
        public var offset: String?
        public var params: [String: JSON]?
        public var script: Elastic.Elasticsearch.Script?
        public var timeZone: String?

        public init(
            buckets: Int64? = nil,
            field: String? = nil,
            format: String? = nil,
            minimumInterval: Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregation.MinimumInterval? = nil,
            missing: Elastic.Elasticsearch.DateTime? = nil,
            offset: String? = nil,
            params: [String: JSON]? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            timeZone: String? = nil
        ) {
            self.buckets = buckets
            self.field = field
            self.format = format
            self.minimumInterval = minimumInterval
            self.missing = missing
            self.offset = offset
            self.params = params
            self.script = script
            self.timeZone = timeZone
        }
    }
}

extension Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregation.MinimumInterval.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "minute": .minute
            case "hour": .hour
            case "day": .day
            case "month": .month
            case "year": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .minute: "minute"
        case .hour: "hour"
        case .day: "day"
        case .month: "month"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregation.MinimumInterval {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("second"), .string("minute"), .string("hour"), .string("day"), .string("month"), .string("year")].contains(json) {
                    return .choice(try Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregation.MinimumInterval.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregation.MinimumInterval.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregation.MinimumInterval {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case minute
        case hour
        case day
        case month
        case year
        case other(String)
    }
}

extension Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregation {
    public enum MinimumInterval: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.AggregationsAutoDateHistogramAggregation.MinimumInterval.Choice)
        indirect case text(String)
        case other(JSON)
    }
}
