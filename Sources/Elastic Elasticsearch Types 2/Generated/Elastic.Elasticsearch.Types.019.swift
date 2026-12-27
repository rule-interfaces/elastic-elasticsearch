public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcrGetAutoFollowPatternAutoFollowPattern: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var pattern: Elastic.Elasticsearch.CcrGetAutoFollowPatternAutoFollowPatternSummary

        public init(name: String, pattern: Elastic.Elasticsearch.CcrGetAutoFollowPatternAutoFollowPatternSummary) {
            self.name = name
            self.pattern = pattern
        }
    }
}
