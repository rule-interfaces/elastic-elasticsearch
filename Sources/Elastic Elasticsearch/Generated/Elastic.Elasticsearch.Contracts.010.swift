public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Label {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Label {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Label.Item { .init(contract: contract, index: index, name: name) }
}
