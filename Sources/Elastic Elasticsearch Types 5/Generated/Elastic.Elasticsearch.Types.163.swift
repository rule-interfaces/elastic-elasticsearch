public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestCsvProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var targetFields: Elastic.Elasticsearch.Fields
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var emptyValue: JSON?
        public var ignoreMissing: Bool?
        public var quote: String?
        public var separator: String?
        public var trim: Bool?

        public init(
            field: String,
            targetFields: Elastic.Elasticsearch.Fields,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            emptyValue: JSON? = nil,
            ignoreMissing: Bool? = nil,
            quote: String? = nil,
            separator: String? = nil,
            trim: Bool? = nil
        ) {
            self.field = field
            self.targetFields = targetFields
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.emptyValue = emptyValue
            self.ignoreMissing = ignoreMissing
            self.quote = quote
            self.separator = separator
            self.trim = trim
        }
    }
}
