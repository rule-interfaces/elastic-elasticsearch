public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPhraseSuggestOption: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var score: Double
        public var highlighted: String?
        public var collateMatch: Bool?

        public init(text: String, score: Double, highlighted: String? = nil, collateMatch: Bool? = nil) {
            self.text = text
            self.score = score
            self.highlighted = highlighted
            self.collateMatch = collateMatch
        }
    }
}
