public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path {
    public struct Tasks: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var tasks: Elastic.Elasticsearch.Path.Tasks { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Tasks {
    public func get(
        actions: ElasticElasticsearchContracts7.Tasks.Request.GetQuery.Actions? = nil,
        detailed: Bool? = nil,
        groupBy: ElasticElasticsearchContracts7.Tasks.Request.GetQuery.GroupBy? = nil,
        nodes: Elastic.Elasticsearch.NodeIdsForm? = nil,
        parentTaskId: String? = nil,
        timeout: String? = nil,
        waitForCompletion: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.TasksTaskListResponseBase {
        try await self.contract.tasks.get(
            ElasticElasticsearchContracts7.Tasks.Request.GetQuery(
                actions: actions,
                detailed: detailed,
                groupBy: groupBy,
                nodes: nodes,
                parentTaskId: parentTaskId,
                timeout: timeout,
                waitForCompletion: waitForCompletion
            )
        )
    }
}
