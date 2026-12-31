public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Prometheus.Dataset.Api {
    public struct V1: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let dataset: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Dataset.Api {
    public var v1: Elastic.Elasticsearch.Path.Prometheus.Dataset.Api.V1 { .init(contract: contract, dataset: dataset) }
}
