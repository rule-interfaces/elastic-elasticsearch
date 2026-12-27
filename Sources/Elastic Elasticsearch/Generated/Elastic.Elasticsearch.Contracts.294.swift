public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Item {
    public struct Lifecycle: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var lifecycle: Elastic.Elasticsearch.Path.Item.Lifecycle { .init(contract: contract, index: index) }
}
