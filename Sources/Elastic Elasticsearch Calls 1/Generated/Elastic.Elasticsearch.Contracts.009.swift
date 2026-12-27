public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Reindex {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskId: String
    }
}

extension Elastic.Elasticsearch.Path.Reindex {
    public func callAsFunction(_ taskId: String) -> Elastic.Elasticsearch.Path.Reindex.Item { .init(contract: contract, taskId: taskId) }
}

extension Elastic.Elasticsearch.Path.Reindex.Item {
    public func cancel(waitForCompletion: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Reindex.Reply.Cancel {
        try await self.contract.reindex.cancel(taskId: self.taskId, ElasticElasticsearchContracts1.Reindex.RequestValues.CancelQuery(waitForCompletion: waitForCompletion))
    }

    public func get(waitForCompletion: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Reindex.Reply.GetTaskId {
        try await self.contract.reindex.get(taskId: self.taskId, ElasticElasticsearchContracts1.Reindex.RequestValues.GetTaskIdQuery(waitForCompletion: waitForCompletion, timeout: timeout))
    }

    public func rethrottle(
        requestsPerSecond: Double,
        groupBy: ElasticElasticsearchContracts1.Reindex.RequestValues.RethrottleQuery.GroupBy? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Reindex.Reply.Rethrottle {
        try await self.contract.reindex.rethrottle(taskId: self.taskId, ElasticElasticsearchContracts1.Reindex.RequestValues.RethrottleQuery(requestsPerSecond: requestsPerSecond, groupBy: groupBy))
    }
}
