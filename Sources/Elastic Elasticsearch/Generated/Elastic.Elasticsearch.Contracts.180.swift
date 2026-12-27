public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Watcher.WatchStep {
    public struct Deactivate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let watchId: String
    }
}

extension Elastic.Elasticsearch.Path.Watcher.WatchStep {
    public var deactivate: Elastic.Elasticsearch.Path.Watcher.WatchStep.Deactivate { .init(contract: contract, watchId: watchId) }
}

extension Elastic.Elasticsearch.Path.Watcher.WatchStep.Deactivate {
    public func callAsFunction() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Deactivate.Reply.CallAsFunction {
        try await self.contract.watcher.watch.deactivate(watchId: self.watchId)
    }

    public func put() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Deactivate.Reply.Put {
        try await self.contract.watcher.watch.deactivate.put(watchId: self.watchId)
    }
}
