public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Watcher.WatchStep {
    public struct Ack: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let watchId: String
    }
}

extension Elastic.Elasticsearch.Path.Watcher.WatchStep {
    public var ack: Elastic.Elasticsearch.Path.Watcher.WatchStep.Ack { .init(contract: contract, watchId: watchId) }
}

extension Elastic.Elasticsearch.Path.Watcher.WatchStep.Ack {
    public func callAsFunction() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Ack.Reply.CallAsFunctionWatchId {
        try await self.contract.watcher.watch.ack(watchId: self.watchId)
    }

    public func put() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Ack.Reply.PutWatchId {
        try await self.contract.watcher.watch.ack.put(watchId: self.watchId)
    }
}
