public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Cache: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var cache: Elastic.Elasticsearch.Path.Cache { .init(contract: contract) }
}
