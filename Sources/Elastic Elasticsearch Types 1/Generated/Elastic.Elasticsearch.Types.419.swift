public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesFieldUsageStatsInvertedIndex: Hashable, Sendable, JSON.Coded {
        public var terms: Int64
        public var postings: Int64
        public var proximity: Int64
        public var positions: Int64
        public var termFrequencies: Int64
        public var offsets: Int64
        public var payloads: Int64

        public init(terms: Int64, postings: Int64, proximity: Int64, positions: Int64, termFrequencies: Int64, offsets: Int64, payloads: Int64) {
            self.terms = terms
            self.postings = postings
            self.proximity = proximity
            self.positions = positions
            self.termFrequencies = termFrequencies
            self.offsets = offsets
            self.payloads = payloads
        }
    }
}
