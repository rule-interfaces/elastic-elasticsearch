public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Tasks {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskId: String
    }
}

extension Elastic.Elasticsearch.Path.Tasks {
    public func callAsFunction(_ taskId: String) -> Elastic.Elasticsearch.Path.Tasks.Item { .init(contract: contract, taskId: taskId) }
}

extension Elastic.Elasticsearch.Path.Tasks.Item {
    public func cancel(
        actions: ElasticElasticsearchContracts7.Tasks.Request.CancelTaskIdQuery.Actions? = nil,
        nodes: [String]? = nil,
        parentTaskId: String? = nil,
        waitForCompletion: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.TasksTaskListResponseBase {
        try await self.contract.tasks.cancelTaskId(
            taskId: self.taskId,
            ElasticElasticsearchContracts7.Tasks.Request.CancelTaskIdQuery(actions: actions, nodes: nodes, parentTaskId: parentTaskId, waitForCompletion: waitForCompletion)
        )
    }

    public func get(timeout: String? = nil, waitForCompletion: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Tasks.Reply.GetTaskId {
        try await self.contract.tasks.get(taskId: self.taskId, ElasticElasticsearchContracts7.Tasks.Request.GetTaskIdQuery(timeout: timeout, waitForCompletion: waitForCompletion))
    }
}
