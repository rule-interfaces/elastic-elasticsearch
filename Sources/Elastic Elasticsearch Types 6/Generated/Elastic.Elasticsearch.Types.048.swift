public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankEvalRankEvalTemplate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var template: Elastic.Elasticsearch.Script

        public init(id: String, template: Elastic.Elasticsearch.Script) {
            self.id = id
            self.template = template
        }
    }
}
