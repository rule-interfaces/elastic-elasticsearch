public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesScripting: Hashable, Sendable, JSON.Coded {
        public var cacheEvictions: Int64?
        public var compilations: Int64?
        public var compilationsHistory: [String: Int64]?
        public var compilationLimitTriggered: Int64?
        public var contexts: [Elastic.Elasticsearch.NodesContext]?

        public init(
            cacheEvictions: Int64? = nil,
            compilations: Int64? = nil,
            compilationsHistory: [String: Int64]? = nil,
            compilationLimitTriggered: Int64? = nil,
            contexts: [Elastic.Elasticsearch.NodesContext]? = nil
        ) {
            self.cacheEvictions = cacheEvictions
            self.compilations = compilations
            self.compilationsHistory = compilationsHistory
            self.compilationLimitTriggered = compilationLimitTriggered
            self.contexts = contexts
        }
    }
}
