public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Watcher.Watch {
    public struct Execute: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Watcher.Watch {
    public var execute: Elastic.Elasticsearch.Path.Watcher.Watch.Execute { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Watcher.Watch.Execute {
    public func callAsFunction(
        debug: Bool? = nil,
        actionModes: [String: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionQuery.ActionModes]? = nil,
        alternativeInput: [String: JSON]? = nil,
        ignoreCondition: Bool? = nil,
        recordExecution: Bool? = nil,
        simulatedActions: Elastic.Elasticsearch.WatcherSimulatedActions? = nil,
        triggerData: Elastic.Elasticsearch.WatcherScheduleTriggerEvent? = nil,
        watch: Elastic.Elasticsearch.WatcherWatch? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply.CallAsFunctionQuery {
        try await self.contract.watcher.watch.execute(
            ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionQuery2(debug: debug),
            ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionQuery(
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
        actionModes: [String: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutQuery.ActionModes]? = nil,
        alternativeInput: [String: JSON]? = nil,
        ignoreCondition: Bool? = nil,
        recordExecution: Bool? = nil,
        simulatedActions: Elastic.Elasticsearch.WatcherSimulatedActions? = nil,
        triggerData: Elastic.Elasticsearch.WatcherScheduleTriggerEvent? = nil,
        watch: Elastic.Elasticsearch.WatcherWatch? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply.PutQuery {
        try await self.contract.watcher.watch.execute.put(
            ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutQuery2(debug: debug),
            ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutQuery(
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
