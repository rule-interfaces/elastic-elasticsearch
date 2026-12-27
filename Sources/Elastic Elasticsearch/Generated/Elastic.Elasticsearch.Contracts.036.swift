public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Rollup {
    public struct Job: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Rollup {
    public var job: Elastic.Elasticsearch.Path.Rollup.Job { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Rollup.Job {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Rollup.Job.Reply.Get { try await self.contract.rollup.job.get() }
}
