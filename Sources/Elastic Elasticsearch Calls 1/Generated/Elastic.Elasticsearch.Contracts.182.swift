public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Resolve: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var resolve: Elastic.Elasticsearch.Path.Resolve { .init(contract: contract) }
}
