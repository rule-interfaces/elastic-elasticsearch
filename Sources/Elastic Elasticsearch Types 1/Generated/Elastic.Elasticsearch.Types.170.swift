public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceRerankRerankInputObject: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.InferenceRerankRerankInputObject.TypeValue
        public var value: String
        public var format: Elastic.Elasticsearch.InferenceRerankRerankInputObject.Format?

        public init(type: Elastic.Elasticsearch.InferenceRerankRerankInputObject.TypeValue, value: String, format: Elastic.Elasticsearch.InferenceRerankRerankInputObject.Format? = nil) {
            self.type = type
            self.value = value
            self.format = format
        }
    }
}

extension Elastic.Elasticsearch.InferenceRerankRerankInputObject.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceRerankRerankInputObject.Format {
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

extension Elastic.Elasticsearch.InferenceRerankRerankInputObject {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case other(String)
    }
}

extension Elastic.Elasticsearch.InferenceRerankRerankInputObject {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case base64
        case url
        case other(String)
    }
}
