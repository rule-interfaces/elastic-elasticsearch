import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmGetLifecycleLifecycle: Hashable, Sendable, JSON.Coded {
        public var modifiedDate: Elastic.Elasticsearch.DateTime
        public var policy: Elastic.Elasticsearch.IlmPolicy
        public var version: Int64

        @inline(never)
        public init(modifiedDate: Elastic.Elasticsearch.DateTime, policy: Elastic.Elasticsearch.IlmPolicy, version: Int64) {
            self.modifiedDate = modifiedDate
            self.policy = policy
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmPolicy: Hashable, Sendable, JSON.Coded {
        public var phases: Elastic.Elasticsearch.IlmPhases
        @Named("_meta")
        public var meta: [String: JSON]?

        @inline(never)
        public init(phases: Elastic.Elasticsearch.IlmPhases, meta: [String: JSON]? = nil) {
            self.phases = phases
            self.meta = meta
        }
    }
}
