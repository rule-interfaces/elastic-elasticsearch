public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path {
    public struct TaskType: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func taskType(_ taskType: String) -> Elastic.Elasticsearch.Path.TaskType { .init(contract: contract, taskType: taskType) }
}
