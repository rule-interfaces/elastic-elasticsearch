public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageIlmPolicyStatistics: Hashable, Sendable, JSON.Coded {
        public var indicesManaged: Int64
        public var phases: Elastic.Elasticsearch.XpackUsagePhases

        public init(indicesManaged: Int64, phases: Elastic.Elasticsearch.XpackUsagePhases) {
            self.indicesManaged = indicesManaged
            self.phases = phases
        }
    }
}
