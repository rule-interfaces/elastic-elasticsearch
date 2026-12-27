public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Inference {
    public struct Decision: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Inference {
    public var decision: Elastic.Elasticsearch.Path.Inference.Decision { .init(contract: contract) }
}
