public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Item {
    public struct Migration: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var migration: Elastic.Elasticsearch.Path.Item.Migration { .init(contract: contract, index: index) }
}
