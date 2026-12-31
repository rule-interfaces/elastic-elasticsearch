public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchFieldSuggester: Hashable, Sendable, JSON.Coded {
        public var completion: Elastic.Elasticsearch.SearchCompletionSuggester?
        public var phrase: Elastic.Elasticsearch.SearchPhraseSuggester?
        public var term: Elastic.Elasticsearch.SearchTermSuggester?
        public var prefix: String?
        public var regex: String?
        public var text: String?

        @inline(never)
        public init(
            completion: Elastic.Elasticsearch.SearchCompletionSuggester? = nil,
            phrase: Elastic.Elasticsearch.SearchPhraseSuggester? = nil,
            term: Elastic.Elasticsearch.SearchTermSuggester? = nil,
            prefix: String? = nil,
            regex: String? = nil,
            text: String? = nil
        ) {
            self.completion = completion
            self.phrase = phrase
            self.term = term
            self.prefix = prefix
            self.regex = regex
            self.text = text
        }
    }
}
