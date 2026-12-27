public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceEmbeddingInferenceResult: Hashable, Sendable, JSON.Coded {
        public var embeddingsBytes: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]?
        public var embeddingsBits: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]?
        public var embeddings: [Elastic.Elasticsearch.InferenceDenseEmbeddingResult]?

        public init(
            embeddingsBytes: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]? = nil,
            embeddingsBits: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]? = nil,
            embeddings: [Elastic.Elasticsearch.InferenceDenseEmbeddingResult]? = nil
        ) {
            self.embeddingsBytes = embeddingsBytes
            self.embeddingsBits = embeddingsBits
            self.embeddings = embeddings
        }
    }
}
