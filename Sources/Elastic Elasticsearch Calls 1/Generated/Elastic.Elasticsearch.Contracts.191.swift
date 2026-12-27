public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Validate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var validate: Elastic.Elasticsearch.Path.Validate { .init(contract: contract) }
}
