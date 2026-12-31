public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus {
    public struct Metrics: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus {
    public var metrics: Elastic.Elasticsearch.Path.Prometheus.Metrics { .init(contract: contract) }
}
