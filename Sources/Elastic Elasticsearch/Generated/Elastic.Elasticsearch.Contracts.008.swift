public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Prometheus {
    public struct Metrics: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Prometheus {
    public var metrics: Elastic.Elasticsearch.Path.Prometheus.Metrics { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Prometheus {
    public struct Dataset: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let dataset: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus {
    public func dataset(_ dataset: String) -> Elastic.Elasticsearch.Path.Prometheus.Dataset { .init(contract: contract, dataset: dataset) }
}
