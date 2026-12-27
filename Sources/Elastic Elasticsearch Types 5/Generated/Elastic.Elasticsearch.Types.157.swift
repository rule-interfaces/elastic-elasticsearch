public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestAttachmentProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var ignoreMissing: Bool?
        public var indexedChars: Int64?
        public var indexedCharsField: String?
        public var maxFieldBytes: Elastic.Elasticsearch.ByteSize?
        public var properties: [String]?
        public var targetField: String?
        public var removeBinary: Bool?
        public var resourceName: String?

        public init(
            field: String,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            ignoreMissing: Bool? = nil,
            indexedChars: Int64? = nil,
            indexedCharsField: String? = nil,
            maxFieldBytes: Elastic.Elasticsearch.ByteSize? = nil,
            properties: [String]? = nil,
            targetField: String? = nil,
            removeBinary: Bool? = nil,
            resourceName: String? = nil
        ) {
            self.field = field
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.ignoreMissing = ignoreMissing
            self.indexedChars = indexedChars
            self.indexedCharsField = indexedCharsField
            self.maxFieldBytes = maxFieldBytes
            self.properties = properties
            self.targetField = targetField
            self.removeBinary = removeBinary
            self.resourceName = resourceName
        }
    }
}
