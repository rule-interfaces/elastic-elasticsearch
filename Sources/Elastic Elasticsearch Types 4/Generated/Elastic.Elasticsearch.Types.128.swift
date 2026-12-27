public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryVectorBuilder: Hashable, Sendable, JSON.Coded {
        public var embedding: Elastic.Elasticsearch.Embedding?
        public var textEmbedding: Elastic.Elasticsearch.TextEmbedding?
        public var lookup: Elastic.Elasticsearch.LookupQueryVectorBuilder?

        public init(embedding: Elastic.Elasticsearch.Embedding? = nil, textEmbedding: Elastic.Elasticsearch.TextEmbedding? = nil, lookup: Elastic.Elasticsearch.LookupQueryVectorBuilder? = nil) {
            self.embedding = embedding
            self.textEmbedding = textEmbedding
            self.lookup = lookup
        }
    }
}
