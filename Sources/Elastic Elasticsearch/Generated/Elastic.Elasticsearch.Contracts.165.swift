public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.UpdateByQuery {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskId: String
    }
}

extension Elastic.Elasticsearch.Path.UpdateByQuery {
    public func callAsFunction(_ taskId: String) -> Elastic.Elasticsearch.Path.UpdateByQuery.Item { .init(contract: contract, taskId: taskId) }
}

extension Elastic.Elasticsearch.Path.UpdateByQuery.Item {
    public func rethrottle(requestsPerSecond: Double) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.UpdateByQuery.Reply.Rethrottle {
        try await self.contract.updateByQuery.rethrottle(taskId: self.taskId, ElasticElasticsearchContracts8.UpdateByQuery.Request.RethrottleQuery(requestsPerSecond: requestsPerSecond))
    }
}
