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

extension Elastic.Elasticsearch.Path.SearchableSnapshots.Item {
    public struct Cache: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
    }
}

extension Elastic.Elasticsearch.Path.SearchableSnapshots.Item {
    public var cache: Elastic.Elasticsearch.Path.SearchableSnapshots.Item.Cache { .init(contract: contract, nodeId: nodeId) }
}
