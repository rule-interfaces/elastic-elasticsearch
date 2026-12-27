public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Item.SearchableSnapshots {
    public struct Cache: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.SearchableSnapshots {
    public var cache: Elastic.Elasticsearch.Path.Item.SearchableSnapshots.Cache { .init(contract: contract, index: index) }
}
