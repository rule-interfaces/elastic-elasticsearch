public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsChildrenAggregation: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsIpPrefixAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var prefixLength: Int64
        public var isIpv6: Bool?
        public var appendPrefixLength: Bool?
        public var keyed: Bool?
        public var minDocCount: Int64?

        public init(field: String, prefixLength: Int64, isIpv6: Bool? = nil, appendPrefixLength: Bool? = nil, keyed: Bool? = nil, minDocCount: Int64? = nil) {
            self.field = field
            self.prefixLength = prefixLength
            self.isIpv6 = isIpv6
            self.appendPrefixLength = appendPrefixLength
            self.keyed = keyed
            self.minDocCount = minDocCount
        }
    }
}
