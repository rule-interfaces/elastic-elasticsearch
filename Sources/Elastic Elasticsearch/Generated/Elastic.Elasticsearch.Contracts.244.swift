public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path {
    public struct TransformStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let transformId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func transform(_ transformId: String) -> Elastic.Elasticsearch.Path.TransformStep { .init(contract: contract, transformId: transformId) }
}

extension Elastic.Elasticsearch.Path.TransformStep {
    public func get(
        allowNoMatch: Bool? = nil,
        from: Int64? = nil,
        size: Int64? = nil,
        excludeGenerated: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Reply.GetTransformId {
        try await self.contract.transform.get(
            transformId: self.transformId,
            ElasticElasticsearchContracts8.Transform.Request.GetTransformIdQuery(allowNoMatch: allowNoMatch, from: from, size: size, excludeGenerated: excludeGenerated)
        )
    }

    public func replace(
        _ query: ElasticElasticsearchContracts8.Transform.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts8.Transform.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.transform.replace(transformId: self.transformId, query, request)
    }

    public func delete(force: Bool? = nil, deleteDestIndex: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.transform.delete(
            transformId: self.transformId,
            ElasticElasticsearchContracts8.Transform.Request.DeleteQuery(force: force, deleteDestIndex: deleteDestIndex, timeout: timeout)
        )
    }

    public func reset(force: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.transform.reset(transformId: self.transformId, ElasticElasticsearchContracts8.Transform.Request.ResetQuery(force: force, timeout: timeout))
    }

    public func scheduleNow(timeout: String? = nil, defer: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.transform.scheduleNow(transformId: self.transformId, ElasticElasticsearchContracts8.Transform.Request.ScheduleNowQuery(timeout: timeout, defer: `defer`))
    }

    public func start(timeout: String? = nil, from: String? = nil, initialDelay: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.transform.start(transformId: self.transformId, ElasticElasticsearchContracts8.Transform.Request.StartQuery(timeout: timeout, from: from, initialDelay: initialDelay))
    }

    public func stop(
        allowNoMatch: Bool? = nil,
        force: Bool? = nil,
        timeout: String? = nil,
        waitForCheckpoint: Bool? = nil,
        waitForCompletion: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.transform.stop(
            transformId: self.transformId,
            ElasticElasticsearchContracts8.Transform.Request.StopQuery(
                allowNoMatch: allowNoMatch,
                force: force,
                timeout: timeout,
                waitForCheckpoint: waitForCheckpoint,
                waitForCompletion: waitForCompletion
            )
        )
    }

    public func update(
        _ query: ElasticElasticsearchContracts8.Transform.Request.UpdateQuery,
        _ request: ElasticElasticsearchContracts8.Transform.Request.Update
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Reply.Update {
        try await self.contract.transform.update(transformId: self.transformId, query, request)
    }
}
