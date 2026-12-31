public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api {
    public struct V1: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api {
    public var v1: Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public struct Label: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1 {
    public var label: Elastic.Elasticsearch.Path.Prometheus.Item.Api.V1.Label { .init(contract: contract, index: index) }
}
