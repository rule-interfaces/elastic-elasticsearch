public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public struct Settings: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public var settings: Elastic.Elasticsearch.Path.DataStream.Item.Settings { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.DataStream.Item.Settings {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Settings.Reply.Get {
        try await self.contract.dataStream.settings.get(name: self.name, ElasticElasticsearchContracts3.DataStream.Settings.Request.GetQuery(masterTimeout: masterTimeout))
    }

    public func replace(
        dryRun: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil,
        index: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
        mode: String? = nil,
        routingPath: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.RoutingPath? = nil,
        softDeletes: Elastic.Elasticsearch.IndicesSoftDeletes? = nil,
        sort: Elastic.Elasticsearch.IndicesIndexSegmentSort? = nil,
        numberOfShards: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.NumberOfShards? = nil,
        numberOfReplicas: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.NumberOfReplicas? = nil,
        numberOfRoutingShards: Int64? = nil,
        checkOnStartup: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.CheckOnStartup? = nil,
        codec: String? = nil,
        routingPartitionSize: Elastic.Elasticsearch.Stringifiedinteger? = nil,
        loadFixedBitsetFiltersEagerly: Bool? = nil,
        hidden: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.Hidden? = nil,
        autoExpandReplicas: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.AutoExpandReplicas? = nil,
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
        verifiedBeforeClose: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.VerifiedBeforeClose? = nil,
        format: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.Format? = nil,
        maxSlicesPerScroll: Int64? = nil,
        translog: Elastic.Elasticsearch.IndicesTranslog? = nil,
        queryString: Elastic.Elasticsearch.IndicesSettingsQueryString? = nil,
        priority: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.Priority? = nil,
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
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Settings.Reply.Replace {
        try await self.contract.dataStream.settings.replace(
            name: self.name,
            ElasticElasticsearchContracts3.DataStream.Settings.Request.ReplaceQuery(dryRun: dryRun, masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace(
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
