public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus.Api {
    public struct V1: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api {
    public var v1: Elastic.Elasticsearch.Path.Prometheus.Api.V1 { .init(contract: contract) }
}
