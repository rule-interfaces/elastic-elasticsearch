import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslDenseVectorQuery: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var queryVector: Elastic.Elasticsearch.QueryVector?
        public var queryVectorBuilder: Elastic.Elasticsearch.QueryVectorBuilder?
        public var similarityFunction: Elastic.Elasticsearch.QueryDslDenseVectorQuery.SimilarityFunction?
        public var quantized: Bool?

        public init(
            field: String,
            boost: Double? = nil,
            name: String? = nil,
            queryVector: Elastic.Elasticsearch.QueryVector? = nil,
            queryVectorBuilder: Elastic.Elasticsearch.QueryVectorBuilder? = nil,
            similarityFunction: Elastic.Elasticsearch.QueryDslDenseVectorQuery.SimilarityFunction? = nil,
            quantized: Bool? = nil
        ) {
            self.field = field
            self.boost = boost
            self.name = name
            self.queryVector = queryVector
            self.queryVectorBuilder = queryVectorBuilder
            self.similarityFunction = similarityFunction
            self.quantized = quantized
        }
    }
}

extension Elastic.Elasticsearch.QueryDslDenseVectorQuery.SimilarityFunction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cosine": .cosine
            case "dot_product": .dotProduct
            case "l2_norm": .l2Norm
            case "max_inner_product": .maxInnerProduct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cosine: "cosine"
        case .dotProduct: "dot_product"
        case .l2Norm: "l2_norm"
        case .maxInnerProduct: "max_inner_product"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslDenseVectorQuery {
    public enum SimilarityFunction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case dotProduct
        case l2Norm
        case maxInnerProduct
        case other(String)
    }
}
