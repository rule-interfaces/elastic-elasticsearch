public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceRankedDocument: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var relevanceScore: Double
        public var text: String?

        public init(index: Int64, relevanceScore: Double, text: String? = nil) {
            self.index = index
            self.relevanceScore = relevanceScore
            self.text = text
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceSparseEmbeddingResult: Hashable, Sendable, JSON.Coded {
        public var isTruncated: Bool
        public var embedding: [String: Double]

        public init(isTruncated: Bool, embedding: [String: Double]) {
            self.isTruncated = isTruncated
            self.embedding = embedding
        }
    }
}
