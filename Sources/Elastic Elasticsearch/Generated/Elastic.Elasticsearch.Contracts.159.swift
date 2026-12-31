public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Watcher {
    public struct Query: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Watcher {
    public var query: Elastic.Elasticsearch.Path.Watcher.Query { .init(contract: contract) }
}
