public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsagePhases: Hashable, Sendable, JSON.Coded {
        public var cold: Elastic.Elasticsearch.XpackUsagePhase?
        public var delete: Elastic.Elasticsearch.XpackUsagePhase?
        public var frozen: Elastic.Elasticsearch.XpackUsagePhase?
        public var hot: Elastic.Elasticsearch.XpackUsagePhase?
        public var warm: Elastic.Elasticsearch.XpackUsagePhase?

        public init(
            cold: Elastic.Elasticsearch.XpackUsagePhase? = nil,
            delete: Elastic.Elasticsearch.XpackUsagePhase? = nil,
            frozen: Elastic.Elasticsearch.XpackUsagePhase? = nil,
            hot: Elastic.Elasticsearch.XpackUsagePhase? = nil,
            warm: Elastic.Elasticsearch.XpackUsagePhase? = nil
        ) {
            self.cold = cold
            self.delete = delete
            self.frozen = frozen
            self.hot = hot
            self.warm = warm
        }
    }
}
