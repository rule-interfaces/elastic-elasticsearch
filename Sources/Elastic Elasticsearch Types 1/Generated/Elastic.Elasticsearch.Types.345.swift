public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDocumentExtractionDocumentExtractionContentObjectItem: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObjectItem.TypeValue
        public var value: String
        public var format: Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObjectItem.Format?

        public init(
            type: Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObjectItem.TypeValue,
            value: String,
            format: Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObjectItem.Format? = nil
        ) {
            self.type = type
            self.value = value
            self.format = format
        }
    }
}

extension Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObjectItem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image": .image
            case "pdf": .pdf
            case "html": .html
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .image: "image"
        case .pdf: "pdf"
        case .html: "html"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObjectItem.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base64": .base64
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base64: "base64"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObjectItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case image
        case pdf
        case html
        case other(String)
    }
}

extension Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionContentObjectItem {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base64
        case url
        case other(String)
    }
}
