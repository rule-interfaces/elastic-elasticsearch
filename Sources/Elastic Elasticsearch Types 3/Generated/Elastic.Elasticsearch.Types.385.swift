public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceImageUrlContent: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.InferenceImageUrlContent.TypeValue
        public var imageUrl: Elastic.Elasticsearch.InferenceImageUrl

        public init(imageUrl: Elastic.Elasticsearch.InferenceImageUrl) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(type: Elastic.Elasticsearch.InferenceImageUrlContent.TypeValue, imageUrl: Elastic.Elasticsearch.InferenceImageUrl) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension Elastic.Elasticsearch.InferenceImageUrlContent.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferenceImageUrlContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}
