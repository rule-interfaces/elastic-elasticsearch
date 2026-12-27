public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceAmazonSageMakerServiceSettings: Hashable, Sendable, JSON.Coded {
        public var accessKey: String
        public var endpointName: String
        public var api: Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings.Api
        public var region: String
        public var secretKey: String
        public var similarity: Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings.Similarity?
        public var elementType: Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings.ElementType?
        public var targetModel: String?
        public var targetContainerHostname: String?
        public var inferenceComponentName: String?
        public var batchSize: Int64?
        public var dimensions: Int64?

        public init(
            accessKey: String,
            endpointName: String,
            api: Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings.Api,
            region: String,
            secretKey: String,
            similarity: Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings.Similarity? = nil,
            elementType: Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings.ElementType? = nil,
            targetModel: String? = nil,
            targetContainerHostname: String? = nil,
            inferenceComponentName: String? = nil,
            batchSize: Int64? = nil,
            dimensions: Int64? = nil
        ) {
            self.accessKey = accessKey
            self.endpointName = endpointName
            self.api = api
            self.region = region
            self.secretKey = secretKey
            self.similarity = similarity
            self.elementType = elementType
            self.targetModel = targetModel
            self.targetContainerHostname = targetContainerHostname
            self.inferenceComponentName = inferenceComponentName
            self.batchSize = batchSize
            self.dimensions = dimensions
        }
    }
}

extension Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings.Api {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openai": .openai
            case "elastic": .elastic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openai: "openai"
        case .elastic: "elastic"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings.Similarity {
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

extension Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings.ElementType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "byte": .byte
            case "float": .float
            case "bit": .bit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .byte: "byte"
        case .float: "float"
        case .bit: "bit"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings {
    public enum Api: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openai
        case elastic
        case other(String)
    }
}

extension Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings {
    public enum Similarity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case dotProduct
        case l2Norm
        case other(String)
    }
}

extension Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings {
    public enum ElementType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case byte
        case float
        case bit
        case other(String)
    }
}
