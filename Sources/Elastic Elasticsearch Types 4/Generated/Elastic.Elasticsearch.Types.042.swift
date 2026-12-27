public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesUpdateAliasesIndicesUpdateAliasesResponseBody: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var errors: Bool?
        public var actionResults: [Elastic.Elasticsearch.IndicesUpdateAliasesAliasActionResult]?

        public init(acknowledged: Bool, errors: Bool? = nil, actionResults: [Elastic.Elasticsearch.IndicesUpdateAliasesAliasActionResult]? = nil) {
            self.acknowledged = acknowledged
            self.errors = errors
            self.actionResults = actionResults
        }
    }
}
