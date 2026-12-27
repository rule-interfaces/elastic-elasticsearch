public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Inference {
    public struct TextEmbedding: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Inference {
    public var textEmbedding: Elastic.Elasticsearch.Path.Inference.TextEmbedding { .init(contract: contract) }
}
