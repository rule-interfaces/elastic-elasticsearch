public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Inference {
    public struct Rerank: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Inference {
    public var rerank: Elastic.Elasticsearch.Path.Inference.Rerank { .init(contract: contract) }
}
