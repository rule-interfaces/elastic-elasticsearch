import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchCompletionSuggestOption: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var collateMatch: Bool?
        public var contexts: [String: [Elastic.Elasticsearch.SearchContext]]?
        public var fields: [String: JSON]?
        @Named("_id")
        public var id: String?
        @Named("_index")
        public var index: String?
        @Named("_routing")
        public var routing: String?
        @Named("_score")
        public var score2: Double?
        @Named("_source")
        public var source: JSON?
        public var score: Double?

        public init(
            text: String,
            collateMatch: Bool? = nil,
            contexts: [String: [Elastic.Elasticsearch.SearchContext]]? = nil,
            fields: [String: JSON]? = nil,
            id: String? = nil,
            index: String? = nil,
            routing: String? = nil,
            score2: Double? = nil,
            source: JSON? = nil,
            score: Double? = nil
        ) {
            self.text = text
            self.collateMatch = collateMatch
            self.contexts = contexts
            self.fields = fields
            self.id = id
            self.index = index
            self.routing = routing
            self.score2 = score2
            self.source = source
            self.score = score
        }
    }
}
