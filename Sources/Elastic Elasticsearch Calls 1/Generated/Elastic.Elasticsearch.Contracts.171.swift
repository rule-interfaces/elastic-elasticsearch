public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Lifecycle: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var lifecycle: Elastic.Elasticsearch.Path.Lifecycle { .init(contract: contract) }
}
