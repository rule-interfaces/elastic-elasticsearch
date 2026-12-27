public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct DeleteByQuery: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var deleteByQuery: Elastic.Elasticsearch.Path.DeleteByQuery { .init(contract: contract) }
}
