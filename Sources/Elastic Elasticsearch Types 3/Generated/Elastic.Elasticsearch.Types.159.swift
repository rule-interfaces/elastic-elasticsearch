import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslSparseVectorQuery: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var query: String?
        public var prune: Bool?
        public var pruningConfig: Elastic.Elasticsearch.TokenPruningConfig?
        public var queryVector: [String: Double]?
        public var inferenceId: String?

        public init(
            field: String,
            boost: Double? = nil,
            name: String? = nil,
            query: String? = nil,
            prune: Bool? = nil,
            pruningConfig: Elastic.Elasticsearch.TokenPruningConfig? = nil,
            queryVector: [String: Double]? = nil,
            inferenceId: String? = nil
        ) {
            self.field = field
            self.boost = boost
            self.name = name
            self.query = query
            self.prune = prune
            self.pruningConfig = pruningConfig
            self.queryVector = queryVector
            self.inferenceId = inferenceId
        }
    }
}
