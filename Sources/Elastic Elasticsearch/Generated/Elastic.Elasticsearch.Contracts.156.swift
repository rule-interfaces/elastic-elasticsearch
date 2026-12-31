public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Watcher.Watch {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Watcher.Watch {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Watcher.Watch.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Watcher.Watch.Item {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Reply.Get { try await self.contract.watcher.watch.get(id: self.id) }

    public func post(
        active: Bool? = nil,
        ifPrimaryTerm: Int64? = nil,
        ifSeqNo: Int64? = nil,
        version: Int64? = nil,
        actions: [String: Elastic.Elasticsearch.WatcherAction]? = nil,
        condition: Elastic.Elasticsearch.WatcherConditionContainer? = nil,
        input: Elastic.Elasticsearch.WatcherInputContainer? = nil,
        metadata: [String: JSON]? = nil,
        throttlePeriod: Elastic.Elasticsearch.Duration? = nil,
        throttlePeriodInMillis: Int64? = nil,
        transform: Elastic.Elasticsearch.TransformContainer? = nil,
        trigger: Elastic.Elasticsearch.WatcherTriggerContainer? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Reply.Post {
        try await self.contract.watcher.watch.post(
            id: self.id,
            ElasticElasticsearchContracts8.Watcher.Watch.Request.PostQuery(active: active, ifPrimaryTerm: ifPrimaryTerm, ifSeqNo: ifSeqNo, version: version),
            ElasticElasticsearchContracts8.Watcher.Watch.Request.Post(
                actions: actions,
                condition: condition,
                input: input,
                metadata: metadata,
                throttlePeriod: throttlePeriod,
                throttlePeriodInMillis: throttlePeriodInMillis,
                transform: transform,
                trigger: trigger
            )
        )
    }

    public func replace(
        active: Bool? = nil,
        ifPrimaryTerm: Int64? = nil,
        ifSeqNo: Int64? = nil,
        version: Int64? = nil,
        actions: [String: Elastic.Elasticsearch.WatcherAction]? = nil,
        condition: Elastic.Elasticsearch.WatcherConditionContainer? = nil,
        input: Elastic.Elasticsearch.WatcherInputContainer? = nil,
        metadata: [String: JSON]? = nil,
        throttlePeriod: Elastic.Elasticsearch.Duration? = nil,
        throttlePeriodInMillis: Int64? = nil,
        transform: Elastic.Elasticsearch.TransformContainer? = nil,
        trigger: Elastic.Elasticsearch.WatcherTriggerContainer? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Reply.Replace {
        try await self.contract.watcher.watch.replace(
            id: self.id,
            ElasticElasticsearchContracts8.Watcher.Watch.Request.ReplaceQuery(active: active, ifPrimaryTerm: ifPrimaryTerm, ifSeqNo: ifSeqNo, version: version),
            ElasticElasticsearchContracts8.Watcher.Watch.Request.Replace(
                actions: actions,
                condition: condition,
                input: input,
                metadata: metadata,
                throttlePeriod: throttlePeriod,
                throttlePeriodInMillis: throttlePeriodInMillis,
                transform: transform,
                trigger: trigger
            )
        )
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Reply.Delete { try await self.contract.watcher.watch.delete(id: self.id) }
}
