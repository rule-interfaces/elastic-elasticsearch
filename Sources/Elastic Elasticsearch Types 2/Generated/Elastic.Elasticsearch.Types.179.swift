public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlInfoDatafeeds: Hashable, Sendable, JSON.Coded {
        public var scrollSize: Int64

        public init(scrollSize: Int64) {
            self.scrollSize = scrollSize
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesUsageNodeUsage: Hashable, Sendable, JSON.Coded {
        public var restActions: [String: Int64]
        public var since: Int64
        public var timestamp: Int64
        public var aggregations: [String: JSON]

        public init(restActions: [String: Int64], since: Int64, timestamp: Int64, aggregations: [String: JSON]) {
            self.restActions = restActions
            self.since = since
            self.timestamp = timestamp
            self.aggregations = aggregations
        }
    }
}
