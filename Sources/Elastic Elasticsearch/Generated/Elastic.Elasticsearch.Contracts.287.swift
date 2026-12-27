public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Item {
    public struct Clone: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var clone: Elastic.Elasticsearch.Path.Item.Clone { .init(contract: contract, index: index) }
}
