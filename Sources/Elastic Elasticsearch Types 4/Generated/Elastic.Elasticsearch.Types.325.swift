public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceEmbeddingContentObject: Hashable, Sendable, JSON.Coded {
        public var content: Elastic.Elasticsearch.InferenceEmbeddingContentObjectGroup

        public init(content: Elastic.Elasticsearch.InferenceEmbeddingContentObjectGroup) {
            self.content = content
        }
    }
}
