public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmExplainLifecycleLifecycleExplainPhaseExecution: Hashable, Sendable, JSON.Coded {
        public var policy: String
        public var version: Int64
        public var modifiedDateInMillis: Int64
        public var phaseDefinition: Elastic.Elasticsearch.IlmPhase?

        public init(policy: String, version: Int64, modifiedDateInMillis: Int64, phaseDefinition: Elastic.Elasticsearch.IlmPhase? = nil) {
            self.policy = policy
            self.version = version
            self.modifiedDateInMillis = modifiedDateInMillis
            self.phaseDefinition = phaseDefinition
        }
    }
}
