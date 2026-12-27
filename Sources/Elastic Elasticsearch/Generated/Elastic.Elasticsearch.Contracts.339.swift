public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path {
    public struct ItemStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let alias: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func callAsFunction(_ alias: String) -> Elastic.Elasticsearch.Path.ItemStep { .init(contract: contract, alias: alias) }
}
