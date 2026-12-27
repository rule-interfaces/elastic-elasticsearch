public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct CreateFrom: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var createFrom: Elastic.Elasticsearch.Path.CreateFrom { .init(contract: contract) }
}
