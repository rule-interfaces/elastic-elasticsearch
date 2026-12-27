public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.DataStream {
    public struct Migrate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.DataStream {
    public var migrate: Elastic.Elasticsearch.Path.DataStream.Migrate { .init(contract: contract) }
}
