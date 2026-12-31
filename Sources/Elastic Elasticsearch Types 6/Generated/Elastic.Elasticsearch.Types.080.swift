public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSearchRequestCoordinatorMetadata: Hashable, Sendable, JSON.Coded {
        public var source: Elastic.Elasticsearch.SearchSearchRequestBody?
        public var indices: [String]?

        @inline(never)
        public init(source: Elastic.Elasticsearch.SearchSearchRequestBody? = nil, indices: [String]? = nil) {
            self.source = source
            self.indices = indices
        }
    }
}
