public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public struct Label: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public var label: Elastic.Elasticsearch.Path.Prometheus.Api.V1.Label { .init(contract: contract) }
}
