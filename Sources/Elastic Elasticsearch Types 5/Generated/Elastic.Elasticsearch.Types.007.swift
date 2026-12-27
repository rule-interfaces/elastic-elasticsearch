public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchRescore: Hashable, Sendable, JSON.Coded {
        public var windowSize: Int64?
        public var query: Elastic.Elasticsearch.SearchRescoreQuery?
        public var learningToRank: Elastic.Elasticsearch.SearchLearningToRank?
        public var script: Elastic.Elasticsearch.SearchScriptRescore?

        public init(
            windowSize: Int64? = nil,
            query: Elastic.Elasticsearch.SearchRescoreQuery? = nil,
            learningToRank: Elastic.Elasticsearch.SearchLearningToRank? = nil,
            script: Elastic.Elasticsearch.SearchScriptRescore? = nil
        ) {
            self.windowSize = windowSize
            self.query = query
            self.learningToRank = learningToRank
            self.script = script
        }
    }
}
