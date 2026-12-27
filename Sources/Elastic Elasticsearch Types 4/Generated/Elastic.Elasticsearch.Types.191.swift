public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnnEvalKnnEvalVectorsQuerySource: Hashable, Sendable, JSON.Coded {
        public let from: Elastic.Elasticsearch.KnnEvalKnnEvalVectorsQuerySource.From
        public var vectors: [Elastic.Elasticsearch.KnnEvalKnnEvalQueryVector]

        public init(vectors: [Elastic.Elasticsearch.KnnEvalKnnEvalQueryVector]) {
            self.vectors = vectors
            self.from = .vectors
        }

        private init(from: Elastic.Elasticsearch.KnnEvalKnnEvalVectorsQuerySource.From, vectors: [Elastic.Elasticsearch.KnnEvalKnnEvalQueryVector]) {
            self.from = from
            self.vectors = vectors
        }
    }
}

extension Elastic.Elasticsearch.KnnEvalKnnEvalVectorsQuerySource.From {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.KnnEvalKnnEvalVectorsQuerySource {
    public enum From: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vectors
    }
}
