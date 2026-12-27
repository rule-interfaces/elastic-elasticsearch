public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Prometheus {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus {
    public func callAsFunction(_ index: String) -> Elastic.Elasticsearch.Path.Prometheus.Item { .init(contract: contract, index: index) }
}
