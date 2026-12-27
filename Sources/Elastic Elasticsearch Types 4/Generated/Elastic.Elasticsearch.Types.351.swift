public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsExtendedSearchUsage: Hashable, Sendable, JSON.Coded {
        public var retrievers: Elastic.Elasticsearch.ClusterStatsExtendedRetrieversSearchUsage?
        public var section: Elastic.Elasticsearch.ClusterStatsExtendedSectionSearchUsage?

        public init(retrievers: Elastic.Elasticsearch.ClusterStatsExtendedRetrieversSearchUsage? = nil, section: Elastic.Elasticsearch.ClusterStatsExtendedSectionSearchUsage? = nil) {
            self.retrievers = retrievers
            self.section = section
        }
    }
}
