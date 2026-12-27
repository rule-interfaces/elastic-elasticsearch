public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestSetProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var copyFrom: String?
        public var ignoreEmptyValue: Bool?
        public var mediaType: String?
        public var override: Bool?
        public var value: JSON?

        public init(
            field: String,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            copyFrom: String? = nil,
            ignoreEmptyValue: Bool? = nil,
            mediaType: String? = nil,
            override: Bool? = nil,
            value: JSON? = nil
        ) {
            self.field = field
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.copyFrom = copyFrom
            self.ignoreEmptyValue = ignoreEmptyValue
            self.mediaType = mediaType
            self.override = override
            self.value = value
        }
    }
}
