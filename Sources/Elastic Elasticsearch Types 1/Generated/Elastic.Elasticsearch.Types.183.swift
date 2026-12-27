public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsGeoLinePoint: Hashable, Sendable, JSON.Coded {
        public var field: String

        public init(field: String) {
            self.field = field
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsGeoLineSort: Hashable, Sendable, JSON.Coded {
        public var field: String

        public init(field: String) {
            self.field = field
        }
    }
}
