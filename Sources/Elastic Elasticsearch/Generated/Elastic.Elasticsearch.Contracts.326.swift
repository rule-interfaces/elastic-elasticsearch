public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Item {
    public struct SearchableSnapshots: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var searchableSnapshots: Elastic.Elasticsearch.Path.Item.SearchableSnapshots { .init(contract: contract, index: index) }
}
