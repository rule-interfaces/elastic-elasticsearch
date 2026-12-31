public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item {
    public func get(
        allowNoMatch: Bool? = nil,
        from: Int64? = nil,
        size: Int64? = nil,
        excludeGenerated: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply.GetId {
        try await self.contract.ml.dataFrame.analytics.get(
            id: self.id,
            ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.GetIdQuery(allowNoMatch: allowNoMatch, from: from, size: size, excludeGenerated: excludeGenerated)
        )
    }

    public func replace(
        analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer,
        dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination,
        source: Elastic.Elasticsearch.MlDataframeAnalyticsSource,
        allowLazyStart: Bool? = nil,
        analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields? = nil,
        description: String? = nil,
        maxNumThreads: Int64? = nil,
        meta: [String: JSON]? = nil,
        modelMemoryLimit: String? = nil,
        headers: [String: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Replace.Headers]? = nil,
        version: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply.Replace {
        try await self.contract.ml.dataFrame.analytics.replace(
            id: self.id,
            ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Replace(
                analysis: analysis,
                dest: dest,
                source: source,
                allowLazyStart: allowLazyStart,
                analyzedFields: analyzedFields,
                description: description,
                maxNumThreads: maxNumThreads,
                meta: meta,
                modelMemoryLimit: modelMemoryLimit,
                headers: headers,
                version: version
            )
        )
    }

    public func delete(force: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.dataFrame.analytics.delete(id: self.id, ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.DeleteQuery(force: force, timeout: timeout))
    }

    public func start(
        _ query: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.StartQuery,
        _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Start
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply.Start {
        try await self.contract.ml.dataFrame.analytics.start(id: self.id, query, request)
    }

    public func stop(
        _ query: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.StopQuery,
        _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Stop
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply.Stop {
        try await self.contract.ml.dataFrame.analytics.stop(id: self.id, query, request)
    }

    public func update(
        description: String? = nil,
        modelMemoryLimit: String? = nil,
        maxNumThreads: Int64? = nil,
        allowLazyStart: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply.Update {
        try await self.contract.ml.dataFrame.analytics.update(
            id: self.id,
            ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Update(
                description: description,
                modelMemoryLimit: modelMemoryLimit,
                maxNumThreads: maxNumThreads,
                allowLazyStart: allowLazyStart
            )
        )
    }
}
