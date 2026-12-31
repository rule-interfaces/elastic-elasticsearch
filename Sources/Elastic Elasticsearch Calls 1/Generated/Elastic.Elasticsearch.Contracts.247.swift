public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors {
    public func callAsFunction(_ jobId: String) -> Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item { .init(contract: contract, jobId: jobId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item {
    public func close(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.CloseQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Close
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.Close {
        try await self.contract.ml.anomalyDetectors.close(jobId: self.jobId, query, request)
    }

    public func get(allowNoMatch: Bool? = nil, excludeGenerated: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.GetJobId {
        try await self.contract.ml.anomalyDetectors.get(
            jobId: self.jobId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.GetJobIdQuery(allowNoMatch: allowNoMatch, excludeGenerated: excludeGenerated)
        )
    }

    public func replace(
        analysisConfig: Elastic.Elasticsearch.MlAnalysisConfig,
        dataDescription: Elastic.Elasticsearch.MlDataDescription,
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreThrottled: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        allowLazyOpen: Bool? = nil,
        analysisLimits: Elastic.Elasticsearch.MlAnalysisLimits? = nil,
        backgroundPersistInterval: Elastic.Elasticsearch.Duration? = nil,
        customSettings: JSON? = nil,
        dailyModelSnapshotRetentionAfterDays: Int64? = nil,
        datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig? = nil,
        description: String? = nil,
        jobId: String? = nil,
        groups: [String]? = nil,
        modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig? = nil,
        modelSnapshotRetentionDays: Int64? = nil,
        renormalizationWindowDays: Int64? = nil,
        resultsIndexName: String? = nil,
        resultsRetentionDays: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.Replace {
        try await self.contract.ml.anomalyDetectors.replace(
            jobId: self.jobId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.ReplaceQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreThrottled: ignoreThrottled,
                ignoreUnavailable: ignoreUnavailable
            ),
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Replace(
                analysisConfig: analysisConfig,
                dataDescription: dataDescription,
                allowLazyOpen: allowLazyOpen,
                analysisLimits: analysisLimits,
                backgroundPersistInterval: backgroundPersistInterval,
                customSettings: customSettings,
                dailyModelSnapshotRetentionAfterDays: dailyModelSnapshotRetentionAfterDays,
                datafeedConfig: datafeedConfig,
                description: description,
                jobId: jobId,
                groups: groups,
                modelPlotConfig: modelPlotConfig,
                modelSnapshotRetentionDays: modelSnapshotRetentionDays,
                renormalizationWindowDays: renormalizationWindowDays,
                resultsIndexName: resultsIndexName,
                resultsRetentionDays: resultsRetentionDays
            )
        )
    }

    public func delete(
        force: Bool? = nil,
        deleteUserAnnotations: Bool? = nil,
        waitForCompletion: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.anomalyDetectors.delete(
            jobId: self.jobId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.DeleteQuery(force: force, deleteUserAnnotations: deleteUserAnnotations, waitForCompletion: waitForCompletion)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func flush(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.FlushQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Flush
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.Flush {
        try await self.contract.ml.anomalyDetectors.flush(jobId: self.jobId, query, request)
    }

    public func open(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.OpenQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Open
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.Open {
        try await self.contract.ml.anomalyDetectors.open(jobId: self.jobId, query, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func data(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.DataQuery,
        _ request: [JSON]
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.Data {
        try await self.contract.ml.anomalyDetectors.data(jobId: self.jobId, query, request)
    }

    public func reset(waitForCompletion: Bool? = nil, deleteUserAnnotations: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.anomalyDetectors.reset(
            jobId: self.jobId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.ResetQuery(waitForCompletion: waitForCompletion, deleteUserAnnotations: deleteUserAnnotations)
        )
    }

    public func update(
        allowLazyOpen: Bool? = nil,
        analysisLimits: Elastic.Elasticsearch.MlAnalysisMemoryLimit? = nil,
        backgroundPersistInterval: Elastic.Elasticsearch.Duration? = nil,
        customSettings: [String: JSON]? = nil,
        categorizationFilters: [String]? = nil,
        description: String? = nil,
        modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig? = nil,
        modelPruneWindow: Elastic.Elasticsearch.Duration? = nil,
        dailyModelSnapshotRetentionAfterDays: Int64? = nil,
        modelSnapshotRetentionDays: Int64? = nil,
        renormalizationWindowDays: Int64? = nil,
        resultsRetentionDays: Int64? = nil,
        groups: [String]? = nil,
        detectors: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Update.Detectors? = nil,
        perPartitionCategorization: Elastic.Elasticsearch.MlPerPartitionCategorization? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.Update {
        try await self.contract.ml.anomalyDetectors.update(
            jobId: self.jobId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Update(
                allowLazyOpen: allowLazyOpen,
                analysisLimits: analysisLimits,
                backgroundPersistInterval: backgroundPersistInterval,
                customSettings: customSettings,
                categorizationFilters: categorizationFilters,
                description: description,
                modelPlotConfig: modelPlotConfig,
                modelPruneWindow: modelPruneWindow,
                dailyModelSnapshotRetentionAfterDays: dailyModelSnapshotRetentionAfterDays,
                modelSnapshotRetentionDays: modelSnapshotRetentionDays,
                renormalizationWindowDays: renormalizationWindowDays,
                resultsRetentionDays: resultsRetentionDays,
                groups: groups,
                detectors: detectors,
                perPartitionCategorization: perPartitionCategorization
            )
        )
    }
}
