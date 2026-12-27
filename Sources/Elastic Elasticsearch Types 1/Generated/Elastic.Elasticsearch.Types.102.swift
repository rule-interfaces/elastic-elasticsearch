public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsNestedAggregation: Hashable, Sendable, JSON.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsParentAggregation: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsRoaringBitmapAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var missing: Int64?

        public init(field: String, missing: Int64? = nil) {
            self.field = field
            self.missing = missing
        }
    }
}
