public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingSparseVectorIndexOptions: Hashable, Sendable, JSON.Coded {
        public var prune: Bool?
        public var pruningConfig: Elastic.Elasticsearch.TokenPruningConfig?

        public init(prune: Bool? = nil, pruningConfig: Elastic.Elasticsearch.TokenPruningConfig? = nil) {
            self.prune = prune
            self.pruningConfig = pruningConfig
        }
    }
}
