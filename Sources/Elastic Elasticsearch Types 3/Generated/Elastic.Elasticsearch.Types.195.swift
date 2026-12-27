public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesUpdateAliasesAliasActionResult: Hashable, Sendable, JSON.Coded {
        public var action: Elastic.Elasticsearch.IndicesUpdateAliasesAliasActionSummary
        public var status: Int64
        public var error: Elastic.Elasticsearch.ErrorCause?

        public init(action: Elastic.Elasticsearch.IndicesUpdateAliasesAliasActionSummary, status: Int64, error: Elastic.Elasticsearch.ErrorCause? = nil) {
            self.action = action
            self.status = status
            self.error = error
        }
    }
}
