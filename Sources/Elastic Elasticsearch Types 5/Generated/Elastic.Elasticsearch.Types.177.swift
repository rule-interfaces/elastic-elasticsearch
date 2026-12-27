public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestGsubProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var pattern: String
        public var replacement: String
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var ignoreMissing: Bool?
        public var targetField: String?

        public init(
            field: String,
            pattern: String,
            replacement: String,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            ignoreMissing: Bool? = nil,
            targetField: String? = nil
        ) {
            self.field = field
            self.pattern = pattern
            self.replacement = replacement
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.ignoreMissing = ignoreMissing
            self.targetField = targetField
        }
    }
}
