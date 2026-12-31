public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Item {
    public struct Graph: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var graph: Elastic.Elasticsearch.Path.Item.Graph { .init(contract: contract, index: index) }
}
