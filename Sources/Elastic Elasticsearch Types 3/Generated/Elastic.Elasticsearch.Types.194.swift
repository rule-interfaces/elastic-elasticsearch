public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesUpdateAliasesRemoveIndexAction: Hashable, Sendable, JSON.Coded {
        public var index: String?
        public var indices: Elastic.Elasticsearch.Indices?

        public init(index: String? = nil, indices: Elastic.Elasticsearch.Indices? = nil) {
            self.index = index
            self.indices = indices
        }
    }
}
