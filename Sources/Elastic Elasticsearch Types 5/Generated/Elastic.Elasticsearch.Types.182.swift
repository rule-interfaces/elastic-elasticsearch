public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestKeyValueProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var fieldSplit: String
        public var valueSplit: String
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var excludeKeys: [String]?
        public var ignoreMissing: Bool?
        public var includeKeys: [String]?
        public var prefix: String?
        public var stripBrackets: Bool?
        public var targetField: String?
        public var trimKey: String?
        public var trimValue: String?

        public init(
            field: String,
            fieldSplit: String,
            valueSplit: String,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            excludeKeys: [String]? = nil,
            ignoreMissing: Bool? = nil,
            includeKeys: [String]? = nil,
            prefix: String? = nil,
            stripBrackets: Bool? = nil,
            targetField: String? = nil,
            trimKey: String? = nil,
            trimValue: String? = nil
        ) {
            self.field = field
            self.fieldSplit = fieldSplit
            self.valueSplit = valueSplit
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.excludeKeys = excludeKeys
            self.ignoreMissing = ignoreMissing
            self.includeKeys = includeKeys
            self.prefix = prefix
            self.stripBrackets = stripBrackets
            self.targetField = targetField
            self.trimKey = trimKey
            self.trimValue = trimValue
        }
    }
}
