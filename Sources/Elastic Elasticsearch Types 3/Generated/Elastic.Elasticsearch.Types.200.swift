public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDocumentExtractionDocumentExtractionContentObject: Hashable, Sendable, JSON.Coded {
        public var content: Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObjectItem

        public init(content: Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObjectItem) {
            self.content = content
        }
    }
}
