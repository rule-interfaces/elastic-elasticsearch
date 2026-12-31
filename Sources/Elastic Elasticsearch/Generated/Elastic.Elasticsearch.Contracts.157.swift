public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Watcher.Watch.Item {
    public struct Execute: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Watcher.Watch.Item {
    public var execute: Elastic.Elasticsearch.Path.Watcher.Watch.Item.Execute { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Watcher.Watch.Item.Execute {
    public func callAsFunction(
        debug: Bool? = nil,
        actionModes: [String: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionId.ActionModes]? = nil,
        alternativeInput: [String: JSON]? = nil,
        ignoreCondition: Bool? = nil,
        recordExecution: Bool? = nil,
        simulatedActions: Elastic.Elasticsearch.WatcherSimulatedActions? = nil,
        triggerData: Elastic.Elasticsearch.WatcherScheduleTriggerEvent? = nil,
        watch: Elastic.Elasticsearch.WatcherWatch? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply.CallAsFunctionId {
        try await self.contract.watcher.watch.execute(
            id: self.id,
            ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionIdQuery(debug: debug),
            ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionId(
                actionModes: actionModes,
                alternativeInput: alternativeInput,
                ignoreCondition: ignoreCondition,
                recordExecution: recordExecution,
                simulatedActions: simulatedActions,
                triggerData: triggerData,
                watch: watch
            )
        )
    }

    public func put(
        debug: Bool? = nil,
        actionModes: [String: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutId.ActionModes]? = nil,
        alternativeInput: [String: JSON]? = nil,
        ignoreCondition: Bool? = nil,
        recordExecution: Bool? = nil,
        simulatedActions: Elastic.Elasticsearch.WatcherSimulatedActions? = nil,
        triggerData: Elastic.Elasticsearch.WatcherScheduleTriggerEvent? = nil,
        watch: Elastic.Elasticsearch.WatcherWatch? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply.PutId {
        try await self.contract.watcher.watch.execute.put(
            id: self.id,
            ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutIdQuery(debug: debug),
            ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutId(
                actionModes: actionModes,
                alternativeInput: alternativeInput,
                ignoreCondition: ignoreCondition,
                recordExecution: recordExecution,
                simulatedActions: simulatedActions,
                triggerData: triggerData,
                watch: watch
            )
        )
    }
}
