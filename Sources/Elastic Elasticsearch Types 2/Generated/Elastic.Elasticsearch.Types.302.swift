public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesScriptCache: Hashable, Sendable, JSON.Coded {
        public var cacheEvictions: Int64?
        public var compilationLimitTriggered: Int64?
        public var compilations: Int64?
        public var context: String?

        public init(cacheEvictions: Int64? = nil, compilationLimitTriggered: Int64? = nil, compilations: Int64? = nil, context: String? = nil) {
            self.cacheEvictions = cacheEvictions
            self.compilationLimitTriggered = compilationLimitTriggered
            self.compilations = compilations
            self.context = context
        }
    }
}
