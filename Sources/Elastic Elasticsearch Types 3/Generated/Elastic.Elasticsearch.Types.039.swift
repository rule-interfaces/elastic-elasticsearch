public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceInferenceResult: Hashable, Sendable, JSON.Coded {
        public var embeddingsBytes: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]?
        public var embeddingsBits: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]?
        public var embeddings: [Elastic.Elasticsearch.InferenceDenseEmbeddingResult]?
        public var textEmbeddingBytes: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]?
        public var textEmbeddingBits: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]?
        public var textEmbedding: [Elastic.Elasticsearch.InferenceDenseEmbeddingResult]?
        public var sparseEmbedding: [Elastic.Elasticsearch.InferenceSparseEmbeddingResult]?
        public var completion: [Elastic.Elasticsearch.InferenceCompletionResult]?
        public var rerank: [Elastic.Elasticsearch.InferenceRankedDocument]?

        public init(
            embeddingsBytes: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]? = nil,
            embeddingsBits: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]? = nil,
            embeddings: [Elastic.Elasticsearch.InferenceDenseEmbeddingResult]? = nil,
            textEmbeddingBytes: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]? = nil,
            textEmbeddingBits: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]? = nil,
            textEmbedding: [Elastic.Elasticsearch.InferenceDenseEmbeddingResult]? = nil,
            sparseEmbedding: [Elastic.Elasticsearch.InferenceSparseEmbeddingResult]? = nil,
            completion: [Elastic.Elasticsearch.InferenceCompletionResult]? = nil,
            rerank: [Elastic.Elasticsearch.InferenceRankedDocument]? = nil
        ) {
            self.embeddingsBytes = embeddingsBytes
            self.embeddingsBits = embeddingsBits
            self.embeddings = embeddings
            self.textEmbeddingBytes = textEmbeddingBytes
            self.textEmbeddingBits = textEmbeddingBits
            self.textEmbedding = textEmbedding
            self.sparseEmbedding = sparseEmbedding
            self.completion = completion
            self.rerank = rerank
        }
    }
}
