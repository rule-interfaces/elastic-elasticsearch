public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDenseEmbeddingByteResult: Hashable, Sendable, JSON.Coded {
        public var embedding: [Int64]

        public init(embedding: [Int64]) {
            self.embedding = embedding
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDenseEmbeddingResult: Hashable, Sendable, JSON.Coded {
        public var embedding: [Double]

        public init(embedding: [Double]) {
            self.embedding = embedding
        }
    }
}
