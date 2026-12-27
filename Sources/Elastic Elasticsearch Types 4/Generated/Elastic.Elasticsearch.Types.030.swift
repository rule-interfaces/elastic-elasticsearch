public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetScriptContextContext: Hashable, Sendable, JSON.Coded {
        public var methods: [Elastic.Elasticsearch.GetScriptContextContextMethod]
        public var name: String

        public init(methods: [Elastic.Elasticsearch.GetScriptContextContextMethod], name: String) {
            self.methods = methods
            self.name = name
        }
    }
}
