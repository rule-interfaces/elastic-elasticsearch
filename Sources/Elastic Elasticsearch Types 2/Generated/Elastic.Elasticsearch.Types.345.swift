public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPhraseSuggestHighlight: Hashable, Sendable, JSON.Coded {
        public var postTag: String
        public var preTag: String

        public init(postTag: String, preTag: String) {
            self.postTag = postTag
            self.preTag = preTag
        }
    }
}
