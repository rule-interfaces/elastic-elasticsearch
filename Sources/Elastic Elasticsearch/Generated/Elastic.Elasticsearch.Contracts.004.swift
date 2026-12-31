public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Prometheus {
    public struct Namespace: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let dataset: String
        package let namespace: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus {
    public func namespace(_ dataset: String, _ namespace: String) -> Elastic.Elasticsearch.Path.Prometheus.Namespace { .init(contract: contract, dataset: dataset, namespace: namespace) }
}
