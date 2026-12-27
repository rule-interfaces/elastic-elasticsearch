public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceOpenAIServiceSettings: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var apiKey: String?
        public var clientId: String?
        public var clientSecret: String?
        public var dimensions: Int64?
        public var organizationId: String?
        public var rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting?
        public var scopes: [String]?
        public var similarity: Elastic.Elasticsearch.InferenceOpenAIServiceSettings.Similarity?
        public var tokenUrl: String?
        public var url: String?

        public init(
            modelId: String,
            apiKey: String? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil,
            dimensions: Int64? = nil,
            organizationId: String? = nil,
            rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting? = nil,
            scopes: [String]? = nil,
            similarity: Elastic.Elasticsearch.InferenceOpenAIServiceSettings.Similarity? = nil,
            tokenUrl: String? = nil,
            url: String? = nil
        ) {
            self.modelId = modelId
            self.apiKey = apiKey
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.dimensions = dimensions
            self.organizationId = organizationId
            self.rateLimit = rateLimit
            self.scopes = scopes
            self.similarity = similarity
            self.tokenUrl = tokenUrl
            self.url = url
        }
    }
}

extension Elastic.Elasticsearch.InferenceOpenAIServiceSettings.Similarity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cosine": .cosine
            case "dot_product": .dotProduct
            case "l2_norm": .l2Norm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cosine: "cosine"
        case .dotProduct: "dot_product"
        case .l2Norm: "l2_norm"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceOpenAIServiceSettings {
    public enum Similarity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case dotProduct
        case l2Norm
        case other(String)
    }
}
