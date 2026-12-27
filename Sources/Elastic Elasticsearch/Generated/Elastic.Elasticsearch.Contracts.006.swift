public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public struct Status: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Api.V1 {
    public var status: Elastic.Elasticsearch.Path.Prometheus.Api.V1.Status { .init(contract: contract) }
}
