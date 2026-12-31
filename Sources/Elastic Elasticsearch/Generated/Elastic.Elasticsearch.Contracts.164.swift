public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Watcher {
    public struct WatchStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let watchId: String
    }
}

extension Elastic.Elasticsearch.Path.Watcher {
    public func watch(_ watchId: String) -> Elastic.Elasticsearch.Path.Watcher.WatchStep { .init(contract: contract, watchId: watchId) }
}
