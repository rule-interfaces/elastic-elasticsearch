public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedding: Hashable, Sendable, JSON.Coded {
        public var input: Elastic.Elasticsearch.KnnEmbeddingInput
        public var inferenceId: String?
        public var timeout: Elastic.Elasticsearch.Duration?

        public init(input: Elastic.Elasticsearch.KnnEmbeddingInput, inferenceId: String? = nil, timeout: Elastic.Elasticsearch.Duration? = nil) {
            self.input = input
            self.inferenceId = inferenceId
            self.timeout = timeout
        }
    }
}
