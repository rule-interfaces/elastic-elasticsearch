public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestMaxmind: Hashable, Sendable, JSON.Coded {
        public var accountId: String

        public init(accountId: String) {
            self.accountId = accountId
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnnEvalKnnEvalQuerySourceSummary: Hashable, Sendable, JSON.Coded {
        public var from: Elastic.Elasticsearch.KnnEvalKnnEvalQuerySourceSummary.From

        public init(from: Elastic.Elasticsearch.KnnEvalKnnEvalQuerySourceSummary.From) {
            self.from = from
        }
    }
}

extension Elastic.Elasticsearch.KnnEvalKnnEvalQuerySourceSummary.From {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "docs": .docs
            case "vectors": .vectors
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .docs: "docs"
        case .vectors: "vectors"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.KnnEvalKnnEvalQuerySourceSummary {
    public enum From: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case docs
        case vectors
        case other(String)
    }
}
