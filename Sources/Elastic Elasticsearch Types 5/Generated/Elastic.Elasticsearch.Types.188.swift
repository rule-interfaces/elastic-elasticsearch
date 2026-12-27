public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestRedactProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var patterns: [String]
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var patternDefinitions: [String: String]?
        public var prefix: String?
        public var suffix: String?
        public var ignoreMissing: Bool?
        public var skipIfUnlicensed: Bool?
        public var traceRedact: Bool?

        public init(
            field: String,
            patterns: [String],
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            patternDefinitions: [String: String]? = nil,
            prefix: String? = nil,
            suffix: String? = nil,
            ignoreMissing: Bool? = nil,
            skipIfUnlicensed: Bool? = nil,
            traceRedact: Bool? = nil
        ) {
            self.field = field
            self.patterns = patterns
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.patternDefinitions = patternDefinitions
            self.prefix = prefix
            self.suffix = suffix
            self.ignoreMissing = ignoreMissing
            self.skipIfUnlicensed = skipIfUnlicensed
            self.traceRedact = traceRedact
        }
    }
}
