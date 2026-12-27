public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceJinaAIServiceSettings: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var modelId: String
        public var rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting?
        public var similarity: Elastic.Elasticsearch.InferenceJinaAIServiceSettings.Similarity?
        public var dimensions: Int64?
        public var embeddingType: Elastic.Elasticsearch.InferenceJinaAIServiceSettings.EmbeddingType?
        public var multimodalModel: Bool?

        public init(
            apiKey: String,
            modelId: String,
            rateLimit: Elastic.Elasticsearch.InferenceRateLimitSetting? = nil,
            similarity: Elastic.Elasticsearch.InferenceJinaAIServiceSettings.Similarity? = nil,
            dimensions: Int64? = nil,
            embeddingType: Elastic.Elasticsearch.InferenceJinaAIServiceSettings.EmbeddingType? = nil,
            multimodalModel: Bool? = nil
        ) {
            self.apiKey = apiKey
            self.modelId = modelId
            self.rateLimit = rateLimit
            self.similarity = similarity
            self.dimensions = dimensions
            self.embeddingType = embeddingType
            self.multimodalModel = multimodalModel
        }
    }
}

extension Elastic.Elasticsearch.InferenceJinaAIServiceSettings.Similarity {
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

extension Elastic.Elasticsearch.InferenceJinaAIServiceSettings.EmbeddingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "binary": .binary
            case "bit": .bit
            case "float": .float
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .binary: "binary"
        case .bit: "bit"
        case .float: "float"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceJinaAIServiceSettings {
    public enum Similarity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case dotProduct
        case l2Norm
        case other(String)
    }
}

extension Elastic.Elasticsearch.InferenceJinaAIServiceSettings {
    public enum EmbeddingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case binary
        case bit
        case float
        case other(String)
    }
}
