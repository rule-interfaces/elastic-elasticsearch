public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsSearchUsageStats: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var queries: [String: Int64]
        public var rescorers: [String: Int64]
        public var sections: [String: Int64]
        public var retrievers: [String: Int64]
        public var extended: Elastic.Elasticsearch.ClusterStatsExtendedSearchUsage

        public init(
            total: Int64,
            queries: [String: Int64],
            rescorers: [String: Int64],
            sections: [String: Int64],
            retrievers: [String: Int64],
            extended: Elastic.Elasticsearch.ClusterStatsExtendedSearchUsage
        ) {
            self.total = total
            self.queries = queries
            self.rescorers = rescorers
            self.sections = sections
            self.retrievers = retrievers
            self.extended = extended
        }
    }
}
