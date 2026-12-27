public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceOpenShiftAiServiceSettings: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var url: String
        public var modelId: String?
        public var maxInputTokens: Int64?
        public var similarity: Elastic.Elasticsearch.InferenceOpenShiftAiServiceSettings.Similarity?
        public var rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting?

        public init(
            apiKey: String,
            url: String,
            modelId: String? = nil,
            maxInputTokens: Int64? = nil,
            similarity: Elastic.Elasticsearch.InferenceOpenShiftAiServiceSettings.Similarity? = nil,
            rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting? = nil
        ) {
            self.apiKey = apiKey
            self.url = url
            self.modelId = modelId
            self.maxInputTokens = maxInputTokens
            self.similarity = similarity
            self.rateLimit = rateLimit
        }
    }
}

extension Elastic.Elasticsearch.InferenceOpenShiftAiServiceSettings.Similarity {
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

extension Elastic.Elasticsearch.InferenceOpenShiftAiServiceSettings {
    public enum Similarity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case dotProduct
        case l2Norm
        case other(String)
    }
}
