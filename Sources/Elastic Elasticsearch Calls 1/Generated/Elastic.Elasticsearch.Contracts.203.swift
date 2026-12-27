public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Inference {
    public struct Embedding: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Inference {
    public var embedding: Elastic.Elasticsearch.Path.Inference.Embedding { .init(contract: contract) }
}
