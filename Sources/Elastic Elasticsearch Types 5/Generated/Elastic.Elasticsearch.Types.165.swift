public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestDateIndexNameProcessor: Hashable, Sendable, JSON.Coded {
        public var dateRounding: String
        public var field: String
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var dateFormats: [String]?
        public var indexNameFormat: String?
        public var indexNamePrefix: String?
        public var locale: String?
        public var timezone: String?

        public init(
            dateRounding: String,
            field: String,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            dateFormats: [String]? = nil,
            indexNameFormat: String? = nil,
            indexNamePrefix: String? = nil,
            locale: String? = nil,
            timezone: String? = nil
        ) {
            self.dateRounding = dateRounding
            self.field = field
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.dateFormats = dateFormats
            self.indexNameFormat = indexNameFormat
            self.indexNamePrefix = indexNamePrefix
            self.locale = locale
            self.timezone = timezone
        }
    }
}
