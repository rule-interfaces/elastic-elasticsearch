public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.TaskType {
    public struct All: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
    }
}

extension Elastic.Elasticsearch.Path.TaskType {
    public var all: Elastic.Elasticsearch.Path.TaskType.All { .init(contract: contract, taskType: taskType) }
}

extension Elastic.Elasticsearch.Path.TaskType.All {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Inference.All.Reply.Get { try await self.contract.inference.all.get(taskType: self.taskType) }
}
