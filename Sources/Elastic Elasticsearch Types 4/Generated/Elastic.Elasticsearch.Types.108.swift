public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformGetNodeStatsTransformNodeFullStats: Hashable, Sendable, JSON.Coded {
        public var total: Elastic.Elasticsearch.TransformGetNodeStatsTransformNodeStats
        @Rest
        public var additional: [String: Elastic.Elasticsearch.TransformGetNodeStatsTransformNodeStats]

        public init(total: Elastic.Elasticsearch.TransformGetNodeStatsTransformNodeStats, additional: [String: Elastic.Elasticsearch.TransformGetNodeStatsTransformNodeStats] = [:]) {
            self.total = total
            self.additional = additional
        }
    }
}
