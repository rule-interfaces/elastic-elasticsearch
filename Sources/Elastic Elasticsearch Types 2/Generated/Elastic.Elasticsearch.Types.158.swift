public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnnEvalKnnEvalDocsQuerySource: Hashable, Sendable, JSON.Coded {
        public let from: Elastic.Elasticsearch.KnnEvalKnnEvalDocsQuerySource.From
        public var size: Int64
        public var seed: Int64?

        public init(size: Int64, seed: Int64? = nil) {
            self.size = size
            self.seed = seed
            self.from = .docs
        }

        private init(from: Elastic.Elasticsearch.KnnEvalKnnEvalDocsQuerySource.From, size: Int64, seed: Int64?) {
            self.from = from
            self.size = size
            self.seed = seed
        }
    }
}

extension Elastic.Elasticsearch.KnnEvalKnnEvalDocsQuerySource.From {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.KnnEvalKnnEvalDocsQuerySource {
    public enum From: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case docs
    }
}
