public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Migration: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var migration: Elastic.Elasticsearch.Path.Migration { .init(contract: contract) }
}
