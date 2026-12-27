public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestDateProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var formats: [String]
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var locale: String?
        public var targetField: String?
        public var timezone: String?
        public var outputFormat: String?

        public init(
            field: String,
            formats: [String],
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            locale: String? = nil,
            targetField: String? = nil,
            timezone: String? = nil,
            outputFormat: String? = nil
        ) {
            self.field = field
            self.formats = formats
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.locale = locale
            self.targetField = targetField
            self.timezone = timezone
            self.outputFormat = outputFormat
        }
    }
}
