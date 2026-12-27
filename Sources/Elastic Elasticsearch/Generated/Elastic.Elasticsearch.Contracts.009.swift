public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Prometheus.Dataset {
    public struct Api: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let dataset: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Dataset {
    public var api: Elastic.Elasticsearch.Path.Prometheus.Dataset.Api { .init(contract: contract, dataset: dataset) }
}
