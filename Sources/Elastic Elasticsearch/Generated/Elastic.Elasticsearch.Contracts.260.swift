public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Item {
    public struct Create: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var create: Elastic.Elasticsearch.Path.Item.Create { .init(contract: contract, index: index) }
}
