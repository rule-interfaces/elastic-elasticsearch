public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Encryption: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var encryption: Elastic.Elasticsearch.Path.Encryption { .init(contract: contract) }
}
