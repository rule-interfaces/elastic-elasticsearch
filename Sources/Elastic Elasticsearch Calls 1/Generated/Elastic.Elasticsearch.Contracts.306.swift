public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml {
    public struct Node: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public func node(_ nodeId: String) -> Elastic.Elasticsearch.Path.Ml.Node { .init(contract: contract, nodeId: nodeId) }
}
