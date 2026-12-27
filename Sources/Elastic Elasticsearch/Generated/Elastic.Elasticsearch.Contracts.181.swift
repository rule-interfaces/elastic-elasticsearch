public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Watcher.WatchStep {
    public struct Action: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let watchId: String
        package let actionId: String
    }
}

extension Elastic.Elasticsearch.Path.Watcher.WatchStep {
    public func action(_ actionId: String) -> Elastic.Elasticsearch.Path.Watcher.WatchStep.Action { .init(contract: contract, watchId: watchId, actionId: actionId) }
}

extension Elastic.Elasticsearch.Path.Watcher.WatchStep.Action {
    public func callAsFunction() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Ack.Reply.CallAsFunctionWatchIdActionId {
        try await self.contract.watcher.watch.ack(watchId: self.watchId, actionId: self.actionId)
    }

    public func put() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Ack.Reply.PutWatchIdActionId {
        try await self.contract.watcher.watch.ack.put(watchId: self.watchId, actionId: self.actionId)
    }
}
