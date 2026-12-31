public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceEmbeddingContentObjectItem: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem.TypeValue
        public var value: String
        public var format: Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem.Format?

        public init(type: Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem.TypeValue, value: String, format: Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem.Format? = nil) {
            self.type = type
            self.value = value
            self.format = format
        }
    }
}

extension Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            case "audio": .audio
            case "video": .video
            case "pdf": .pdf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .audio: "audio"
        case .video: "video"
        case .pdf: "pdf"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "base64": .base64
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .base64: "base64"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case audio
        case video
        case pdf
        case other(String)
    }
}

extension Elastic.Elasticsearch.InferenceEmbeddingContentObjectItem {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case base64
        case url
        case other(String)
    }
}
