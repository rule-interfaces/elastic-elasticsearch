public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Watcher.WatchStep {
    public struct Activate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let watchId: String
    }
}

extension Elastic.Elasticsearch.Path.Watcher.WatchStep {
    public var activate: Elastic.Elasticsearch.Path.Watcher.WatchStep.Activate { .init(contract: contract, watchId: watchId) }
}

extension Elastic.Elasticsearch.Path.Watcher.WatchStep.Activate {
    public func callAsFunction() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Activate.Reply.CallAsFunction {
        try await self.contract.watcher.watch.activate(watchId: self.watchId)
    }

    public func put() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Activate.Reply.Put {
        try await self.contract.watcher.watch.activate.put(watchId: self.watchId)
    }
}
