public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Item {
    public struct Settings: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var settings: Elastic.Elasticsearch.Path.Item.Settings { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Settings {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        flatSettings: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        includeDefaults: Bool? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesIndexState] {
        try await self.contract.settings.get(
            index: self.index,
            ElasticElasticsearchContracts3.Settings.Request.GetIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                flatSettings: flatSettings,
                ignoreUnavailable: ignoreUnavailable,
                includeDefaults: includeDefaults,
                local: local,
                masterTimeout: masterTimeout
            )
        )
    }

    public func replace(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        flatSettings: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil,
        preserveExisting: Bool? = nil,
        reopen: Bool? = nil,
        timeout: String? = nil,
        index: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
        mode: String? = nil,
        routingPath: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.RoutingPath? = nil,
        softDeletes: Elastic.Elasticsearch.IndicesSoftDeletes? = nil,
        sort: Elastic.Elasticsearch.IndicesIndexSegmentSort? = nil,
        numberOfShards: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.NumberOfShards? = nil,
        numberOfReplicas: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.NumberOfReplicas? = nil,
        numberOfRoutingShards: Int64? = nil,
        checkOnStartup: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.CheckOnStartup? = nil,
        codec: String? = nil,
        routingPartitionSize: Elastic.Elasticsearch.Stringifiedinteger? = nil,
        loadFixedBitsetFiltersEagerly: Bool? = nil,
        hidden: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.Hidden? = nil,
        autoExpandReplicas: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.AutoExpandReplicas? = nil,
        merge: Elastic.Elasticsearch.IndicesMerge? = nil,
        search: Elastic.Elasticsearch.IndicesSettingsSearch? = nil,
        refreshInterval: Elastic.Elasticsearch.Duration? = nil,
        maxResultWindow: Elastic.Elasticsearch.Stringifiedinteger? = nil,
        maxInnerResultWindow: Int64? = nil,
        maxRescoreWindow: Int64? = nil,
        maxDocvalueFieldsSearch: Int64? = nil,
        maxScriptFields: Int64? = nil,
        maxNgramDiff: Int64? = nil,
        maxShingleDiff: Int64? = nil,
        blocks: Elastic.Elasticsearch.IndicesIndexSettingBlocks? = nil,
        maxRefreshListeners: Int64? = nil,
        analyze: Elastic.Elasticsearch.IndicesSettingsAnalyze? = nil,
        highlight: Elastic.Elasticsearch.IndicesSettingsHighlight? = nil,
        maxTermsCount: Int64? = nil,
        maxRegexLength: Int64? = nil,
        routing: Elastic.Elasticsearch.IndicesIndexRouting? = nil,
        unassigned: Elastic.Elasticsearch.IndicesIndexSettingsUnassigned? = nil,
        gcDeletes: Elastic.Elasticsearch.Duration? = nil,
        defaultPipeline: String? = nil,
        finalPipeline: String? = nil,
        lifecycle: Elastic.Elasticsearch.IndicesIndexSettingsLifecycle? = nil,
        providedName: String? = nil,
        creationDate: Elastic.Elasticsearch.StringifiedEpochTimeUnitMillis? = nil,
        creationDateString: Elastic.Elasticsearch.DateTime? = nil,
        uuid: String? = nil,
        version: Elastic.Elasticsearch.IndicesIndexVersioning? = nil,
        verifiedBeforeClose: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.VerifiedBeforeClose? = nil,
        format: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.Format? = nil,
        maxSlicesPerScroll: Int64? = nil,
        translog: Elastic.Elasticsearch.IndicesTranslog? = nil,
        queryString: Elastic.Elasticsearch.IndicesSettingsQueryString? = nil,
        priority: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.Priority? = nil,
        topMetricsMaxSize: Int64? = nil,
        analysis: Elastic.Elasticsearch.IndicesIndexSettingsAnalysis? = nil,
        settings: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
        timeSeries: Elastic.Elasticsearch.IndicesIndexSettingsTimeSeries? = nil,
        queries: Elastic.Elasticsearch.IndicesQueries? = nil,
        requests: Elastic.Elasticsearch.IndicesRequests? = nil,
        similarity: [String: Elastic.Elasticsearch.IndicesSettingsSimilarity]? = nil,
        mapping: Elastic.Elasticsearch.IndicesMappingLimitSettings? = nil,
        indexingSlowlog: Elastic.Elasticsearch.IndicesIndexingSlowlogSettings? = nil,
        indexingPressure: Elastic.Elasticsearch.IndicesIndexingPressure? = nil,
        store: Elastic.Elasticsearch.IndicesStorage? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.settings.replace(
            index: self.index,
            ElasticElasticsearchContracts3.Settings.Request.ReplaceIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                flatSettings: flatSettings,
                ignoreUnavailable: ignoreUnavailable,
                masterTimeout: masterTimeout,
                preserveExisting: preserveExisting,
                reopen: reopen,
                timeout: timeout
            ),
            ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex(
                index: index,
                mode: mode,
                routingPath: routingPath,
                softDeletes: softDeletes,
                sort: sort,
                numberOfShards: numberOfShards,
                numberOfReplicas: numberOfReplicas,
                numberOfRoutingShards: numberOfRoutingShards,
                checkOnStartup: checkOnStartup,
                codec: codec,
                routingPartitionSize: routingPartitionSize,
                loadFixedBitsetFiltersEagerly: loadFixedBitsetFiltersEagerly,
                hidden: hidden,
                autoExpandReplicas: autoExpandReplicas,
                merge: merge,
                search: search,
                refreshInterval: refreshInterval,
                maxResultWindow: maxResultWindow,
                maxInnerResultWindow: maxInnerResultWindow,
                maxRescoreWindow: maxRescoreWindow,
                maxDocvalueFieldsSearch: maxDocvalueFieldsSearch,
                maxScriptFields: maxScriptFields,
                maxNgramDiff: maxNgramDiff,
                maxShingleDiff: maxShingleDiff,
                blocks: blocks,
                maxRefreshListeners: maxRefreshListeners,
                analyze: analyze,
                highlight: highlight,
                maxTermsCount: maxTermsCount,
                maxRegexLength: maxRegexLength,
                routing: routing,
                unassigned: unassigned,
                gcDeletes: gcDeletes,
                defaultPipeline: defaultPipeline,
                finalPipeline: finalPipeline,
                lifecycle: lifecycle,
                providedName: providedName,
                creationDate: creationDate,
                creationDateString: creationDateString,
                uuid: uuid,
                version: version,
                verifiedBeforeClose: verifiedBeforeClose,
                format: format,
                maxSlicesPerScroll: maxSlicesPerScroll,
                translog: translog,
                queryString: queryString,
                priority: priority,
                topMetricsMaxSize: topMetricsMaxSize,
                analysis: analysis,
                settings: settings,
                timeSeries: timeSeries,
                queries: queries,
                requests: requests,
                similarity: similarity,
                mapping: mapping,
                indexingSlowlog: indexingSlowlog,
                indexingPressure: indexingPressure,
                store: store,
                additional: additional
            )
        )
    }
}
