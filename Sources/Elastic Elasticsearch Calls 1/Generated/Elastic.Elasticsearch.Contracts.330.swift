public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Prometheus: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var prometheus: Elastic.Elasticsearch.Path.Prometheus { .init(contract: contract) }
}
