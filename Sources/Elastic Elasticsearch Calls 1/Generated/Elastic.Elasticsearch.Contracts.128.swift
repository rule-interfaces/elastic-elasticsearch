public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Ilm: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var ilm: Elastic.Elasticsearch.Path.Ilm { .init(contract: contract) }
}
