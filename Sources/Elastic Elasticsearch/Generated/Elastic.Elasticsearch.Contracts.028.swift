public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public struct Status: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public var status: Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Status { .init(contract: contract, index: index) }
}
