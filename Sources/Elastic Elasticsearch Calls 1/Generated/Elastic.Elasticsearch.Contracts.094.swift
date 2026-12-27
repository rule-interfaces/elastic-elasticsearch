import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.DeleteByQuery {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskId: String
    }
}

extension Elastic.Elasticsearch.Path.DeleteByQuery {
    public func callAsFunction(_ taskId: String) -> Elastic.Elasticsearch.Path.DeleteByQuery.Item { .init(contract: contract, taskId: taskId) }
}

extension Elastic.Elasticsearch.Path.DeleteByQuery.Item {
    public func rethrottle(requestsPerSecond: Double) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.TasksTaskListResponseBase {
        try await self.contract.deleteByQuery.rethrottle(taskId: self.taskId, ElasticElasticsearchContracts2.DeleteByQuery.Request.RethrottleQuery(requestsPerSecond: requestsPerSecond))
    }
}
