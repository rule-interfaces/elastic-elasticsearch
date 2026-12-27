public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestAppendProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var value: Elastic.Elasticsearch.IngestAppendProcessor.Value?
        public var mediaType: String?
        public var copyFrom: String?
        public var allowDuplicates: Bool?
        public var ignoreEmptyValues: Bool?

        public init(
            field: String,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            value: Elastic.Elasticsearch.IngestAppendProcessor.Value? = nil,
            mediaType: String? = nil,
            copyFrom: String? = nil,
            allowDuplicates: Bool? = nil,
            ignoreEmptyValues: Bool? = nil
        ) {
            self.field = field
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.value = value
            self.mediaType = mediaType
            self.copyFrom = copyFrom
            self.allowDuplicates = allowDuplicates
            self.ignoreEmptyValues = ignoreEmptyValues
        }
    }
}

extension Elastic.Elasticsearch.IngestAppendProcessor.Value {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IngestAppendProcessor {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}
