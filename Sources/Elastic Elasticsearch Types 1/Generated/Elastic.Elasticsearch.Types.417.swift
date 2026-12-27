public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceString: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.InferenceString.TypeValue
        public var value: String
        public var format: Elastic.Elasticsearch.InferenceString.Format?

        public init(type: Elastic.Elasticsearch.InferenceString.TypeValue, value: String, format: Elastic.Elasticsearch.InferenceString.Format? = nil) {
            self.type = type
            self.value = value
            self.format = format
        }
    }
}

extension Elastic.Elasticsearch.InferenceString.TypeValue {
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

extension Elastic.Elasticsearch.InferenceString.Format.Choice {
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

extension Elastic.Elasticsearch.InferenceString.Format {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("text"), .string("base64"), .string("url")].contains(json) {
                    return .choice(try Elastic.Elasticsearch.InferenceString.Format.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.InferenceString.Format.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.InferenceString.Format {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case base64
        case url
        case other(String)
    }
}

extension Elastic.Elasticsearch.InferenceString {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case audio
        case video
        case pdf
        case other(String)
    }
}

extension Elastic.Elasticsearch.InferenceString {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.InferenceString.Format.Choice)
        indirect case text(String)
        case other(JSON)
    }
}
