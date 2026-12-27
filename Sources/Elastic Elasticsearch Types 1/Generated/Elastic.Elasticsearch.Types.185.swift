public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsIpRangeAggregationRange: Hashable, Sendable, JSON.Coded {
        public var from: Elastic.Elasticsearch.AggregationsIpRangeAggregationRange.From?
        public var mask: String?
        public var to: Elastic.Elasticsearch.AggregationsIpRangeAggregationRange.To?

        public init(from: Elastic.Elasticsearch.AggregationsIpRangeAggregationRange.From? = nil, mask: String? = nil, to: Elastic.Elasticsearch.AggregationsIpRangeAggregationRange.To? = nil) {
            self.from = from
            self.mask = mask
            self.to = to
        }
    }
}

extension Elastic.Elasticsearch.AggregationsIpRangeAggregationRange.From {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsIpRangeAggregationRange.To {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsIpRangeAggregationRange {
    public enum From: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsIpRangeAggregationRange {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}
