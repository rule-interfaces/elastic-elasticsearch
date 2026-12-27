public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1.Label {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1.Label {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Prometheus.Api.V1.Label.Item { .init(contract: contract, name: name) }
}
