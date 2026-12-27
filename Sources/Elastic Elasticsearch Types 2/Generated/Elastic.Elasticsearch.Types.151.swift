public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesContext: Hashable, Sendable, JSON.Coded {
        public var context: String?
        public var compilations: Int64?
        public var cacheEvictions: Int64?
        public var compilationLimitTriggered: Int64?

        public init(context: String? = nil, compilations: Int64? = nil, cacheEvictions: Int64? = nil, compilationLimitTriggered: Int64? = nil) {
            self.context = context
            self.compilations = compilations
            self.cacheEvictions = cacheEvictions
            self.compilationLimitTriggered = compilationLimitTriggered
        }
    }
}
