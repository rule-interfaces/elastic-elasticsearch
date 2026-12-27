public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Prometheus {
    public struct Api: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus {
    public var api: Elastic.Elasticsearch.Path.Prometheus.Api { .init(contract: contract) }
}
