public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Tasks {
    public struct Cancel: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Tasks {
    public var cancel: Elastic.Elasticsearch.Path.Tasks.Cancel { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Tasks.Cancel {
    public func callAsFunction(
        actions: ElasticElasticsearchContracts7.Tasks.Cancel.RequestValues.CallAsFunctionQuery.Actions? = nil,
        nodes: [String]? = nil,
        parentTaskId: String? = nil,
        waitForCompletion: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.TasksTaskListResponseBase {
        try await self.contract.tasks.cancel(
            ElasticElasticsearchContracts7.Tasks.Cancel.RequestValues.CallAsFunctionQuery(actions: actions, nodes: nodes, parentTaskId: parentTaskId, waitForCompletion: waitForCompletion)
        )
    }
}
