public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceRerankedInferenceResult: Hashable, Sendable, JSON.Coded {
        public var rerank: [Elastic.Elasticsearch.InferenceRankedDocument]

        public init(rerank: [Elastic.Elasticsearch.InferenceRankedDocument]) {
            self.rerank = rerank
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceSparseEmbeddingInferenceResult: Hashable, Sendable, JSON.Coded {
        public var sparseEmbedding: [Elastic.Elasticsearch.InferenceSparseEmbeddingResult]

        public init(sparseEmbedding: [Elastic.Elasticsearch.InferenceSparseEmbeddingResult]) {
            self.sparseEmbedding = sparseEmbedding
        }
    }
}
