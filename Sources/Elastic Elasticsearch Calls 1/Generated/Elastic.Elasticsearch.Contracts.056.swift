public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Ccr: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var ccr: Elastic.Elasticsearch.Path.Ccr { .init(contract: contract) }
}
