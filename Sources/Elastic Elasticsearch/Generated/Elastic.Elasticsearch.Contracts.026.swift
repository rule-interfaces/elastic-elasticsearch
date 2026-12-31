public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Rollup.Job {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Rollup.Job {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Rollup.Job.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Rollup.Job.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Rollup.Job.Reply.GetId { try await self.contract.rollup.job.get(id: self.id) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        cron: String,
        groups: Elastic.Elasticsearch.RollupGroupings,
        indexPattern: String,
        pageSize: Int64,
        rollupIndex: String,
        metrics: [Elastic.Elasticsearch.RollupFieldMetric]? = nil,
        timeout: Elastic.Elasticsearch.Duration? = nil,
        headers: [String: ElasticElasticsearchContracts6.Rollup.Job.Request.Replace.Headers]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.rollup.job.replace(
            id: self.id,
            ElasticElasticsearchContracts6.Rollup.Job.Request.Replace(
                cron: cron,
                groups: groups,
                indexPattern: indexPattern,
                pageSize: pageSize,
                rollupIndex: rollupIndex,
                metrics: metrics,
                timeout: timeout,
                headers: headers
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Rollup.Job.Reply.Delete { try await self.contract.rollup.job.delete(id: self.id) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func start() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Rollup.Job.Reply.Start { try await self.contract.rollup.job.start(id: self.id) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func stop(timeout: String? = nil, waitForCompletion: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Rollup.Job.Reply.Stop {
        try await self.contract.rollup.job.stop(id: self.id, ElasticElasticsearchContracts6.Rollup.Job.Request.StopQuery(timeout: timeout, waitForCompletion: waitForCompletion))
    }
}
