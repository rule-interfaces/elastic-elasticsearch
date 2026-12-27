public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmPhase: Hashable, Sendable, JSON.Coded {
        public var actions: Elastic.Elasticsearch.IlmActions?
        public var minAge: Elastic.Elasticsearch.Duration?

        public init(actions: Elastic.Elasticsearch.IlmActions? = nil, minAge: Elastic.Elasticsearch.Duration? = nil) {
            self.actions = actions
            self.minAge = minAge
        }
    }
}
