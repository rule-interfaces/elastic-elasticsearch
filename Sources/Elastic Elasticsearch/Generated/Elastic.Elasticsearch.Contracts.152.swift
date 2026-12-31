public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path {
    public struct UpdateByQuery: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var updateByQuery: Elastic.Elasticsearch.Path.UpdateByQuery { .init(contract: contract) }
}
