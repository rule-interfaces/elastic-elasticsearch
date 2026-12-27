public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml {
    public struct Memory: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public var memory: Elastic.Elasticsearch.Path.Ml.Memory { .init(contract: contract) }
}
