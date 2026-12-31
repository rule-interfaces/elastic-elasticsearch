public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
public import JSON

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
        dest: Elastic.Elasticsearch.TransformDestination,
        source: Elastic.Elasticsearch.TransformSource,
        deferValidation: Bool? = nil,
        timeout: String? = nil,
        description: String? = nil,
        frequency: Elastic.Elasticsearch.Duration? = nil,
        latest: Elastic.Elasticsearch.TransformLatest? = nil,
        meta: [String: JSON]? = nil,
        pivot: Elastic.Elasticsearch.TransformPivot? = nil,
        retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer? = nil,
        settings: Elastic.Elasticsearch.TransformSettings? = nil,
        sync: Elastic.Elasticsearch.TransformSyncContainer? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.transform.replace(
            transformId: self.transformId,
            ElasticElasticsearchContracts8.Transform.Request.ReplaceQuery(deferValidation: deferValidation, timeout: timeout),
            ElasticElasticsearchContracts8.Transform.Request.Replace(
                dest: dest,
                source: source,
                description: description,
                frequency: frequency,
                latest: latest,
                meta: meta,
                pivot: pivot,
                retentionPolicy: retentionPolicy,
                settings: settings,
                sync: sync
            )
        )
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
        deferValidation: Bool? = nil,
        timeout: String? = nil,
        dest: Elastic.Elasticsearch.TransformDestination? = nil,
        description: String? = nil,
        frequency: Elastic.Elasticsearch.Duration? = nil,
        meta: [String: JSON]? = nil,
        source: Elastic.Elasticsearch.TransformSource? = nil,
        settings: Elastic.Elasticsearch.TransformSettings? = nil,
        sync: Elastic.Elasticsearch.TransformSyncContainer? = nil,
        retentionPolicy: ElasticElasticsearchContracts8.Transform.Request.Update.RetentionPolicy? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Reply.Update {
        try await self.contract.transform.update(
            transformId: self.transformId,
            ElasticElasticsearchContracts8.Transform.Request.UpdateQuery(deferValidation: deferValidation, timeout: timeout),
            ElasticElasticsearchContracts8.Transform.Request.Update(
                dest: dest,
                description: description,
                frequency: frequency,
                meta: meta,
                source: source,
                settings: settings,
                sync: sync,
                retentionPolicy: retentionPolicy
            )
        )
    }
}
