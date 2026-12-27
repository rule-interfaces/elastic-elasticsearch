public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Ml: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var ml: Elastic.Elasticsearch.Path.Ml { .init(contract: contract) }
}
