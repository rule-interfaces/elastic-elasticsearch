public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkIndexByScrollFailure: Hashable, Sendable, JSON.Coded {
        public var cause: Elastic.Elasticsearch.ErrorCause
        public var id: String
        public var index: String
        public var status: Int64

        public init(cause: Elastic.Elasticsearch.ErrorCause, id: String, index: String, status: Int64) {
            self.cause = cause
            self.id = id
            self.index = index
            self.status = status
        }
    }
}
