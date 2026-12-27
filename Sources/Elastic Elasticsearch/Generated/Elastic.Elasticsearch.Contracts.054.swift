public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.SearchableSnapshots {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
    }
}

extension Elastic.Elasticsearch.Path.SearchableSnapshots {
    public func callAsFunction(_ nodeId: String) -> Elastic.Elasticsearch.Path.SearchableSnapshots.Item { .init(contract: contract, nodeId: nodeId) }
}
