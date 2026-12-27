public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSuggester: Hashable, Sendable, JSON.Coded {
        public var text: String?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.SearchFieldSuggester]

        public init(text: String? = nil, additional: [String: Elastic.Elasticsearch.SearchFieldSuggester] = [:]) {
            self.text = text
            self.additional = additional
        }
    }
}
