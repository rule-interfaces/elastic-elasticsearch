public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestRemoveProcessor: Hashable, Sendable, JSON.Coded {
        public var field: Elastic.Elasticsearch.Fields
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var keep: Elastic.Elasticsearch.Fields?
        public var ignoreMissing: Bool?

        public init(
            field: Elastic.Elasticsearch.Fields,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            keep: Elastic.Elasticsearch.Fields? = nil,
            ignoreMissing: Bool? = nil
        ) {
            self.field = field
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.keep = keep
            self.ignoreMissing = ignoreMissing
        }
    }
}
