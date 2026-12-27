public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTermSuggestOption: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var score: Double
        public var freq: Int64
        public var highlighted: String?
        public var collateMatch: Bool?

        public init(text: String, score: Double, freq: Int64, highlighted: String? = nil, collateMatch: Bool? = nil) {
            self.text = text
            self.score = score
            self.freq = freq
            self.highlighted = highlighted
            self.collateMatch = collateMatch
        }
    }
}
