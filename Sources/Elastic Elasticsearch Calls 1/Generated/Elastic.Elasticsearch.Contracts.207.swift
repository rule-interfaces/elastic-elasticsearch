public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Inference {
    public struct SparseEmbedding: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Inference {
    public var sparseEmbedding: Elastic.Elasticsearch.Path.Inference.SparseEmbedding { .init(contract: contract) }
}
