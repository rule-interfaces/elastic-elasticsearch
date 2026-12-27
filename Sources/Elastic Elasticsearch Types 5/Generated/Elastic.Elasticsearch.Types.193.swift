public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestScriptProcessor: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var id: String?
        public var lang: Elastic.Elasticsearch.ScriptLanguage?
        public var params: [String: JSON]?
        public var source: Elastic.Elasticsearch.ScriptSource?

        public init(
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            id: String? = nil,
            lang: Elastic.Elasticsearch.ScriptLanguage? = nil,
            params: [String: JSON]? = nil,
            source: Elastic.Elasticsearch.ScriptSource? = nil
        ) {
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.id = id
            self.lang = lang
            self.params = params
            self.source = source
        }
    }
}
