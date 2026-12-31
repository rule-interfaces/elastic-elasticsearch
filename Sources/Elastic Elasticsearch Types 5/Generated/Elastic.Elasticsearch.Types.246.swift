public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InnerRetriever: Hashable, Sendable, JSON.Coded {
        public var retriever: Elastic.Elasticsearch.RetrieverContainer
        public var weight: Double?
        public var normalizer: Elastic.Elasticsearch.InnerRetriever.Normalizer?

        @inline(never)
        public init(retriever: Elastic.Elasticsearch.RetrieverContainer, weight: Double? = nil, normalizer: Elastic.Elasticsearch.InnerRetriever.Normalizer? = nil) {
            self.retriever = retriever
            self.weight = weight
            self.normalizer = normalizer
        }
    }
}

extension Elastic.Elasticsearch.InnerRetriever.Normalizer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "minmax": .minmax
            case "l2_norm": .l2Norm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .minmax: "minmax"
        case .l2Norm: "l2_norm"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InnerRetriever {
    public enum Normalizer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minmax
        case l2Norm
        case other(String)
    }
}
