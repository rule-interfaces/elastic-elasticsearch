public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingSemanticTextIndexOptions: Hashable, Sendable, JSON.Coded {
        public var denseVector: Elastic.Elasticsearch.MappingDenseVectorIndexOptions?
        public var sparseVector: Elastic.Elasticsearch.MappingSparseVectorIndexOptions?

        public init(denseVector: Elastic.Elasticsearch.MappingDenseVectorIndexOptions? = nil, sparseVector: Elastic.Elasticsearch.MappingSparseVectorIndexOptions? = nil) {
            self.denseVector = denseVector
            self.sparseVector = sparseVector
        }
    }
}
