public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesRemoveBlockRemoveIndicesBlockStatus: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var unblocked: Bool?
        public var exception: Elastic.Elasticsearch.ErrorCause?

        public init(name: String, unblocked: Bool? = nil, exception: Elastic.Elasticsearch.ErrorCause? = nil) {
            self.name = name
            self.unblocked = unblocked
            self.exception = exception
        }
    }
}
