public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Sql.Async {
    public struct Status: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Sql.Async {
    public var status: Elastic.Elasticsearch.Path.Sql.Async.Status { .init(contract: contract) }
}
