public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func callAsFunction(_ index: String) -> Elastic.Elasticsearch.Path.Item { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item {
    public func asyncSearch(
        _ query: ElasticElasticsearchContracts.API.Request.AsyncSearchIndexQuery,
        _ request: ElasticElasticsearchContracts.API.Request.AsyncSearchIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AsyncSearchAsyncSearchDocumentResponseBase {
        try await self.contract.asyncSearchIndex(index: self.index, query, request)
    }

    public func deleteByQuery(
        _ query: ElasticElasticsearchContracts.API.Request.DeleteByQueryIndexQuery,
        _ request: ElasticElasticsearchContracts.API.Request.DeleteByQueryIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.DeleteByQueryIndex {
        try await self.contract.deleteByQueryIndex(index: self.index, query, request)
    }

    public func close(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil,
        waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.Close {
        try await self.contract.close(
            index: self.index,
            ElasticElasticsearchContracts.API.Request.CloseQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                masterTimeout: masterTimeout,
                timeout: timeout,
                waitForActiveShards: waitForActiveShards
            )
        )
    }

    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        flatSettings: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        includeDefaults: Bool? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        features: Elastic.Elasticsearch.IndicesGetFeaturesForm? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesIndexState] {
        try await self.contract.get(
            index: self.index,
            ElasticElasticsearchContracts.API.Request.GetIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                flatSettings: flatSettings,
                ignoreUnavailable: ignoreUnavailable,
                includeDefaults: includeDefaults,
                local: local,
                masterTimeout: masterTimeout,
                features: features
            )
        )
    }

    public func replace(
        masterTimeout: String? = nil,
        timeout: String? = nil,
        waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
        aliases: [String: Elastic.Elasticsearch.IndicesAlias]? = nil,
        mappings: Elastic.Elasticsearch.MappingTypeMapping? = nil,
        settings: Elastic.Elasticsearch.IndicesIndexSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.Replace {
        try await self.contract.replace(
            index: self.index,
            ElasticElasticsearchContracts.API.Request.ReplaceQuery(masterTimeout: masterTimeout, timeout: timeout, waitForActiveShards: waitForActiveShards),
            ElasticElasticsearchContracts.API.Request.Replace(aliases: aliases, mappings: mappings, settings: settings)
        )
    }

    public func delete(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesResponseBase {
        try await self.contract.delete(
            index: self.index,
            ElasticElasticsearchContracts.API.Request.DeleteQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                masterTimeout: masterTimeout,
                timeout: timeout
            )
        )
    }

    public func head(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        flatSettings: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        includeDefaults: Bool? = nil,
        local: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) {
        try await self.contract.head(
            index: self.index,
            ElasticElasticsearchContracts.API.Request.HeadIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                flatSettings: flatSettings,
                ignoreUnavailable: ignoreUnavailable,
                includeDefaults: includeDefaults,
                local: local
            )
        )
    }

    public func diskUsage(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        flush: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        runExpensiveTasks: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.diskUsage(
            index: self.index,
            ElasticElasticsearchContracts.API.Request.DiskUsageQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                flush: flush,
                ignoreUnavailable: ignoreUnavailable,
                runExpensiveTasks: runExpensiveTasks
            )
        )
    }

    public func forcemerge(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        flush: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        maxNumSegments: Int64? = nil,
        onlyExpungeDeletes: Bool? = nil,
        waitForCompletion: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesForcemergeForceMergeResponseBody {
        try await self.contract.forcemergeIndex(
            index: self.index,
            ElasticElasticsearchContracts.API.Request.ForcemergeIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                flush: flush,
                ignoreUnavailable: ignoreUnavailable,
                maxNumSegments: maxNumSegments,
                onlyExpungeDeletes: onlyExpungeDeletes,
                waitForCompletion: waitForCompletion
            )
        )
    }

    public func open(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil,
        waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.Open {
        try await self.contract.open(
            index: self.index,
            ElasticElasticsearchContracts.API.Request.OpenQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                masterTimeout: masterTimeout,
                timeout: timeout,
                waitForActiveShards: waitForActiveShards
            )
        )
    }

    public func pit(
        keepAlive: String,
        ignoreUnavailable: Bool? = nil,
        preference: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        allowPartialSearchResults: Bool? = nil,
        maxConcurrentShardRequests: Int64? = nil,
        indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.PitIndex {
        try await self.contract.pitIndex(
            index: self.index,
            ElasticElasticsearchContracts.API.Request.PitIndexQuery(
                keepAlive: keepAlive,
                ignoreUnavailable: ignoreUnavailable,
                preference: preference,
                routing: routing,
                expandWildcards: expandWildcards,
                allowPartialSearchResults: allowPartialSearchResults,
                maxConcurrentShardRequests: maxConcurrentShardRequests
            ),
            ElasticElasticsearchContracts.API.Request.PitIndex(indexFilter: indexFilter)
        )
    }

    public func updateByQuery(
        _ query: ElasticElasticsearchContracts.API.Request.UpdateByQueryIndexQuery,
        _ request: ElasticElasticsearchContracts.API.Request.UpdateByQueryIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.UpdateByQueryIndex {
        try await self.contract.updateByQueryIndex(index: self.index, query, request)
    }
}
