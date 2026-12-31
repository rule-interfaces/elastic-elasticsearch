public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformContainer: Hashable, Sendable, JSON.Coded {
        public var chain: [Elastic.Elasticsearch.TransformContainer]?
        public var script: Elastic.Elasticsearch.ScriptTransform?
        public var search: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.SearchTransform>?

        public init(
            chain: [Elastic.Elasticsearch.TransformContainer]? = nil,
            script: Elastic.Elasticsearch.ScriptTransform? = nil,
            search: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.SearchTransform>? = nil
        ) {
            self.chain = chain
            self.script = script
            self.search = search
        }
    }
}
