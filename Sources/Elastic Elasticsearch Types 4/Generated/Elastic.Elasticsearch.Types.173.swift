public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmPhases: Hashable, Sendable, JSON.Coded {
        public var cold: Elastic.Elasticsearch.IlmPhase?
        public var delete: Elastic.Elasticsearch.IlmPhase?
        public var frozen: Elastic.Elasticsearch.IlmPhase?
        public var hot: Elastic.Elasticsearch.IlmPhase?
        public var warm: Elastic.Elasticsearch.IlmPhase?

        @inline(never)
        public init(
            cold: Elastic.Elasticsearch.IlmPhase? = nil,
            delete: Elastic.Elasticsearch.IlmPhase? = nil,
            frozen: Elastic.Elasticsearch.IlmPhase? = nil,
            hot: Elastic.Elasticsearch.IlmPhase? = nil,
            warm: Elastic.Elasticsearch.IlmPhase? = nil
        ) {
            self.cold = cold
            self.delete = delete
            self.frozen = frozen
            self.hot = hot
            self.warm = warm
        }
    }
}
