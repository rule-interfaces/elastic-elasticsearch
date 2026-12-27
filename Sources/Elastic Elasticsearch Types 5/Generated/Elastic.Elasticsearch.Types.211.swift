public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsScriptedHeuristic: Hashable, Sendable, JSON.Coded {
        public var script: Elastic.Elasticsearch.Script

        public init(script: Elastic.Elasticsearch.Script) {
            self.script = script
        }
    }
}
