import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslScriptQuery: Hashable, Sendable, JSON.Coded {
        public var script: Elastic.Elasticsearch.Script
        public var boost: Double?
        @Named("_name")
        public var name: String?

        public init(script: Elastic.Elasticsearch.Script, boost: Double? = nil, name: String? = nil) {
            self.script = script
            self.boost = boost
            self.name = name
        }
    }
}
