public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestGrokProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var patterns: [String]
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var ecsCompatibility: String?
        public var ignoreMissing: Bool?
        public var patternDefinitions: [String: String]?
        public var traceMatch: Bool?
        public var validateOnly: Bool?

        public init(
            field: String,
            patterns: [String],
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            ecsCompatibility: String? = nil,
            ignoreMissing: Bool? = nil,
            patternDefinitions: [String: String]? = nil,
            traceMatch: Bool? = nil,
            validateOnly: Bool? = nil
        ) {
            self.field = field
            self.patterns = patterns
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.ecsCompatibility = ecsCompatibility
            self.ignoreMissing = ignoreMissing
            self.patternDefinitions = patternDefinitions
            self.traceMatch = traceMatch
            self.validateOnly = validateOnly
        }
    }
}
