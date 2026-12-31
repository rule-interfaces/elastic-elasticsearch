public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Ml {
    public struct Datafeed: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let datafeedId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public func datafeed(_ datafeedId: String) -> Elastic.Elasticsearch.Path.Ml.Datafeed { .init(contract: contract, datafeedId: datafeedId) }
}

extension Elastic.Elasticsearch.Path.Ml.Datafeed {
    public func get(allowNoMatch: Bool? = nil, excludeGenerated: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.GetDatafeedId {
        try await self.contract.ml.datafeeds.get(
            datafeedId: self.datafeedId,
            ElasticElasticsearchContracts5.Ml.Datafeeds.Request.GetDatafeedIdQuery(allowNoMatch: allowNoMatch, excludeGenerated: excludeGenerated)
        )
    }

    public func replace(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreThrottled: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
        chunkingConfig: Elastic.Elasticsearch.MlChunkingConfig? = nil,
        delayedDataCheckConfig: Elastic.Elasticsearch.MlDelayedDataCheckConfig? = nil,
        frequency: Elastic.Elasticsearch.Duration? = nil,
        indices: Elastic.Elasticsearch.Indices? = nil,
        indicesOptions: Elastic.Elasticsearch.IndicesOptions? = nil,
        jobId: String? = nil,
        maxEmptySearches: Int64? = nil,
        maxConsecutiveExtractionFailures: Int64? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        queryDelay: Elastic.Elasticsearch.Duration? = nil,
        runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
        scriptFields: [String: Elastic.Elasticsearch.ScriptField]? = nil,
        scrollSize: Int64? = nil,
        headers: [String: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Replace.Headers]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.Replace {
        try await self.contract.ml.datafeeds.replace(
            datafeedId: self.datafeedId,
            ElasticElasticsearchContracts5.Ml.Datafeeds.Request.ReplaceQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreThrottled: ignoreThrottled,
                ignoreUnavailable: ignoreUnavailable
            ),
            ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Replace(
                aggregations: aggregations,
                chunkingConfig: chunkingConfig,
                delayedDataCheckConfig: delayedDataCheckConfig,
                frequency: frequency,
                indices: indices,
                indicesOptions: indicesOptions,
                jobId: jobId,
                maxEmptySearches: maxEmptySearches,
                maxConsecutiveExtractionFailures: maxConsecutiveExtractionFailures,
                query: query,
                queryDelay: queryDelay,
                runtimeMappings: runtimeMappings,
                scriptFields: scriptFields,
                scrollSize: scrollSize,
                headers: headers
            )
        )
    }

    public func delete(force: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.datafeeds.delete(datafeedId: self.datafeedId, ElasticElasticsearchContracts5.Ml.Datafeeds.Request.DeleteQuery(force: force))
    }

    public func start(
        _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.StartQuery,
        _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Start
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.Start {
        try await self.contract.ml.datafeeds.start(datafeedId: self.datafeedId, query, request)
    }

    public func stop(
        _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.StopQuery,
        _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Stop
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.Stop {
        try await self.contract.ml.datafeeds.stop(datafeedId: self.datafeedId, query, request)
    }

    public func update(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreThrottled: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
        chunkingConfig: Elastic.Elasticsearch.MlChunkingConfig? = nil,
        delayedDataCheckConfig: Elastic.Elasticsearch.MlDelayedDataCheckConfig? = nil,
        frequency: Elastic.Elasticsearch.Duration? = nil,
        indices: [String]? = nil,
        indicesOptions: Elastic.Elasticsearch.IndicesOptions? = nil,
        jobId: String? = nil,
        maxEmptySearches: Int64? = nil,
        maxConsecutiveExtractionFailures: Int64? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        queryDelay: Elastic.Elasticsearch.Duration? = nil,
        runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
        scriptFields: [String: Elastic.Elasticsearch.ScriptField]? = nil,
        scrollSize: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.Update {
        try await self.contract.ml.datafeeds.update(
            datafeedId: self.datafeedId,
            ElasticElasticsearchContracts5.Ml.Datafeeds.Request.UpdateQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreThrottled: ignoreThrottled,
                ignoreUnavailable: ignoreUnavailable
            ),
            ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Update(
                aggregations: aggregations,
                chunkingConfig: chunkingConfig,
                delayedDataCheckConfig: delayedDataCheckConfig,
                frequency: frequency,
                indices: indices,
                indicesOptions: indicesOptions,
                jobId: jobId,
                maxEmptySearches: maxEmptySearches,
                maxConsecutiveExtractionFailures: maxConsecutiveExtractionFailures,
                query: query,
                queryDelay: queryDelay,
                runtimeMappings: runtimeMappings,
                scriptFields: scriptFields,
                scrollSize: scrollSize
            )
        )
    }
}
