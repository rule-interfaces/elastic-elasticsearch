public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceGoogleVertexAIServiceSettings: Hashable, Sendable, JSON.Coded {
        public var serviceAccountJson: String
        public var provider: Elastic.Elasticsearch.InferenceGoogleVertexAIServiceSettings.Provider?
        public var url: String?
        public var streamingUrl: String?
        public var location: String?
        public var modelId: String?
        public var projectId: String?
        public var rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting?
        public var dimensions: Int64?
        public var maxBatchSize: Int64?

        public init(
            serviceAccountJson: String,
            provider: Elastic.Elasticsearch.InferenceGoogleVertexAIServiceSettings.Provider? = nil,
            url: String? = nil,
            streamingUrl: String? = nil,
            location: String? = nil,
            modelId: String? = nil,
            projectId: String? = nil,
            rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting? = nil,
            dimensions: Int64? = nil,
            maxBatchSize: Int64? = nil
        ) {
            self.serviceAccountJson = serviceAccountJson
            self.provider = provider
            self.url = url
            self.streamingUrl = streamingUrl
            self.location = location
            self.modelId = modelId
            self.projectId = projectId
            self.rateLimit = rateLimit
            self.dimensions = dimensions
            self.maxBatchSize = maxBatchSize
        }
    }
}

extension Elastic.Elasticsearch.InferenceGoogleVertexAIServiceSettings.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "google": .google
            case "anthropic": .anthropic
            case "meta": .meta
            case "hugging_face": .huggingFace
            case "mistral": .mistral
            case "ai21": .ai21
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .google: "google"
        case .anthropic: "anthropic"
        case .meta: "meta"
        case .huggingFace: "hugging_face"
        case .mistral: "mistral"
        case .ai21: "ai21"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceGoogleVertexAIServiceSettings {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case google
        case anthropic
        case meta
        case huggingFace
        case mistral
        case ai21
        case other(String)
    }
}
