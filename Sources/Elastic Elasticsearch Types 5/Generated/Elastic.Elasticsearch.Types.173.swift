public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestIpLocationProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var databaseFile: String?
        public var firstOnly: Bool?
        public var ignoreMissing: Bool?
        public var properties: [String]?
        public var targetField: String?
        public var downloadDatabaseOnPipelineCreation: Bool?

        public init(
            field: String,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            databaseFile: String? = nil,
            firstOnly: Bool? = nil,
            ignoreMissing: Bool? = nil,
            properties: [String]? = nil,
            targetField: String? = nil,
            downloadDatabaseOnPipelineCreation: Bool? = nil
        ) {
            self.field = field
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.databaseFile = databaseFile
            self.firstOnly = firstOnly
            self.ignoreMissing = ignoreMissing
            self.properties = properties
            self.targetField = targetField
            self.downloadDatabaseOnPipelineCreation = downloadDatabaseOnPipelineCreation
        }
    }
}
