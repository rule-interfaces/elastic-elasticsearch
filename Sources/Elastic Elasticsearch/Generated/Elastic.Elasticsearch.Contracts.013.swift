public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Prometheus.Namespace {
    public struct Api: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let dataset: String
        package let namespace: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Namespace {
    public var api: Elastic.Elasticsearch.Path.Prometheus.Namespace.Api { .init(contract: contract, dataset: dataset, namespace: namespace) }
}
