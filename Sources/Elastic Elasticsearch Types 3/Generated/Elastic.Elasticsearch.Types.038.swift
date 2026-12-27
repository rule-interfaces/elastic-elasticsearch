public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceTextEmbeddingInferenceResult: Hashable, Sendable, JSON.Coded {
        public var textEmbeddingBytes: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]?
        public var textEmbeddingBits: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]?
        public var textEmbedding: [Elastic.Elasticsearch.InferenceDenseEmbeddingResult]?

        public init(
            textEmbeddingBytes: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]? = nil,
            textEmbeddingBits: [Elastic.Elasticsearch.InferenceDenseEmbeddingByteResult]? = nil,
            textEmbedding: [Elastic.Elasticsearch.InferenceDenseEmbeddingResult]? = nil
        ) {
            self.textEmbeddingBytes = textEmbeddingBytes
            self.textEmbeddingBits = textEmbeddingBits
            self.textEmbedding = textEmbedding
        }
    }
}
