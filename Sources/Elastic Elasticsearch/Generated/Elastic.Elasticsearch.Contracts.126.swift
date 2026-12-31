public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Sql {
    public struct Async: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Sql {
    public var async: Elastic.Elasticsearch.Path.Sql.Async { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Sql.Async {
    public struct Delete: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Sql.Async {
    public var delete: Elastic.Elasticsearch.Path.Sql.Async.Delete { .init(contract: contract) }
}
