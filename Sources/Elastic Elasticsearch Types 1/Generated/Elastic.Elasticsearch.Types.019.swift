import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatIndicesIndicesRecord: Hashable, Sendable, JSON.Coded {
        public var health: String?
        public var status: String?
        public var index: String?
        public var uuid: String?
        public var pri: String?
        public var rep: String?
        @Named("docs.count")
        public var docsCount: Elastic.Elasticsearch.CatIndicesIndicesRecord.DocsCount?
        @Named("docs.deleted")
        public var docsDeleted: Elastic.Elasticsearch.CatIndicesIndicesRecord.DocsDeleted?
        @Named("creation.date")
        public var creationDate: String?
        @Named("creation.date.string")
        public var creationDateString: String?
        @Named("store.size")
        public var storeSize: Elastic.Elasticsearch.CatIndicesIndicesRecord.StoreSize?
        @Named("pri.store.size")
        public var priStoreSize: Elastic.Elasticsearch.CatIndicesIndicesRecord.PriStoreSize?
        @Named("dataset.size")
        public var datasetSize: Elastic.Elasticsearch.CatIndicesIndicesRecord.DatasetSize?
        @Named("completion.size")
        public var completionSize: String?
        @Named("pri.completion.size")
        public var priCompletionSize: String?
        @Named("fielddata.memory_size")
        public var fielddataMemorySize: String?
        @Named("pri.fielddata.memory_size")
        public var priFielddataMemorySize: String?
        @Named("fielddata.evictions")
        public var fielddataEvictions: String?
        @Named("pri.fielddata.evictions")
        public var priFielddataEvictions: String?
        @Named("query_cache.memory_size")
        public var queryCacheMemorySize: String?
        @Named("pri.query_cache.memory_size")
        public var priQueryCacheMemorySize: String?
        @Named("query_cache.evictions")
        public var queryCacheEvictions: String?
        @Named("pri.query_cache.evictions")
        public var priQueryCacheEvictions: String?
        @Named("request_cache.memory_size")
        public var requestCacheMemorySize: String?
        @Named("pri.request_cache.memory_size")
        public var priRequestCacheMemorySize: String?
        @Named("request_cache.evictions")
        public var requestCacheEvictions: String?
        @Named("pri.request_cache.evictions")
        public var priRequestCacheEvictions: String?
        @Named("request_cache.hit_count")
        public var requestCacheHitCount: String?
        @Named("pri.request_cache.hit_count")
        public var priRequestCacheHitCount: String?
        @Named("request_cache.miss_count")
        public var requestCacheMissCount: String?
        @Named("pri.request_cache.miss_count")
        public var priRequestCacheMissCount: String?
        @Named("flush.total")
        public var flushTotal: String?
        @Named("pri.flush.total")
        public var priFlushTotal: String?
        @Named("flush.total_time")
        public var flushTotalTime: String?
        @Named("pri.flush.total_time")
        public var priFlushTotalTime: String?
        @Named("get.current")
        public var getCurrent: String?
        @Named("pri.get.current")
        public var priGetCurrent: String?
        @Named("get.time")
        public var getTime: String?
        @Named("pri.get.time")
        public var priGetTime: String?
        @Named("get.total")
        public var getTotal: String?
        @Named("pri.get.total")
        public var priGetTotal: String?
        @Named("get.exists_time")
        public var getExistsTime: String?
        @Named("pri.get.exists_time")
        public var priGetExistsTime: String?
        @Named("get.exists_total")
        public var getExistsTotal: String?
        @Named("pri.get.exists_total")
        public var priGetExistsTotal: String?
        @Named("get.missing_time")
        public var getMissingTime: String?
        @Named("pri.get.missing_time")
        public var priGetMissingTime: String?
        @Named("get.missing_total")
        public var getMissingTotal: String?
        @Named("pri.get.missing_total")
        public var priGetMissingTotal: String?
        @Named("indexing.delete_current")
        public var indexingDeleteCurrent: String?
        @Named("pri.indexing.delete_current")
        public var priIndexingDeleteCurrent: String?
        @Named("indexing.delete_time")
        public var indexingDeleteTime: String?
        @Named("pri.indexing.delete_time")
        public var priIndexingDeleteTime: String?
        @Named("indexing.delete_total")
        public var indexingDeleteTotal: String?
        @Named("pri.indexing.delete_total")
        public var priIndexingDeleteTotal: String?
        @Named("indexing.index_current")
        public var indexingIndexCurrent: String?
        @Named("pri.indexing.index_current")
        public var priIndexingIndexCurrent: String?
        @Named("indexing.index_time")
        public var indexingIndexTime: String?
        @Named("pri.indexing.index_time")
        public var priIndexingIndexTime: String?
        @Named("indexing.index_total")
        public var indexingIndexTotal: String?
        @Named("pri.indexing.index_total")
        public var priIndexingIndexTotal: String?
        @Named("indexing.index_failed")
        public var indexingIndexFailed: String?
        @Named("pri.indexing.index_failed")
        public var priIndexingIndexFailed: String?
        @Named("merges.current")
        public var mergesCurrent: String?
        @Named("pri.merges.current")
        public var priMergesCurrent: String?
        @Named("merges.current_docs")
        public var mergesCurrentDocs: String?
        @Named("pri.merges.current_docs")
        public var priMergesCurrentDocs: String?
        @Named("merges.current_size")
        public var mergesCurrentSize: String?
        @Named("pri.merges.current_size")
        public var priMergesCurrentSize: String?
        @Named("merges.total")
        public var mergesTotal: String?
        @Named("pri.merges.total")
        public var priMergesTotal: String?
        @Named("merges.total_docs")
        public var mergesTotalDocs: String?
        @Named("pri.merges.total_docs")
        public var priMergesTotalDocs: String?
        @Named("merges.total_size")
        public var mergesTotalSize: String?
        @Named("pri.merges.total_size")
        public var priMergesTotalSize: String?
        @Named("merges.total_time")
        public var mergesTotalTime: String?
        @Named("pri.merges.total_time")
        public var priMergesTotalTime: String?
        @Named("refresh.total")
        public var refreshTotal: String?
        @Named("pri.refresh.total")
        public var priRefreshTotal: String?
        @Named("refresh.time")
        public var refreshTime: String?
        @Named("pri.refresh.time")
        public var priRefreshTime: String?
        @Named("refresh.external_total")
        public var refreshExternalTotal: String?
        @Named("pri.refresh.external_total")
        public var priRefreshExternalTotal: String?
        @Named("refresh.external_time")
        public var refreshExternalTime: String?
        @Named("pri.refresh.external_time")
        public var priRefreshExternalTime: String?
        @Named("refresh.listeners")
        public var refreshListeners: String?
        @Named("pri.refresh.listeners")
        public var priRefreshListeners: String?
        @Named("search.fetch_current")
        public var searchFetchCurrent: String?
        @Named("pri.search.fetch_current")
        public var priSearchFetchCurrent: String?
        @Named("search.fetch_time")
        public var searchFetchTime: String?
        @Named("pri.search.fetch_time")
        public var priSearchFetchTime: String?
        @Named("search.fetch_total")
        public var searchFetchTotal: String?
        @Named("pri.search.fetch_total")
        public var priSearchFetchTotal: String?
        @Named("search.open_contexts")
        public var searchOpenContexts: String?
        @Named("pri.search.open_contexts")
        public var priSearchOpenContexts: String?
        @Named("search.query_current")
        public var searchQueryCurrent: String?
        @Named("pri.search.query_current")
        public var priSearchQueryCurrent: String?
        @Named("search.query_time")
        public var searchQueryTime: String?
        @Named("pri.search.query_time")
        public var priSearchQueryTime: String?
        @Named("search.query_total")
        public var searchQueryTotal: String?
        @Named("pri.search.query_total")
        public var priSearchQueryTotal: String?
        @Named("search.scroll_current")
        public var searchScrollCurrent: String?
        @Named("pri.search.scroll_current")
        public var priSearchScrollCurrent: String?
        @Named("search.scroll_time")
        public var searchScrollTime: String?
        @Named("pri.search.scroll_time")
        public var priSearchScrollTime: String?
        @Named("search.scroll_total")
        public var searchScrollTotal: String?
        @Named("pri.search.scroll_total")
        public var priSearchScrollTotal: String?
        @Named("segments.count")
        public var segmentsCount: String?
        @Named("pri.segments.count")
        public var priSegmentsCount: String?
        @Named("segments.memory")
        public var segmentsMemory: String?
        @Named("pri.segments.memory")
        public var priSegmentsMemory: String?
        @Named("segments.index_writer_memory")
        public var segmentsIndexWriterMemory: String?
        @Named("pri.segments.index_writer_memory")
        public var priSegmentsIndexWriterMemory: String?
        @Named("segments.version_map_memory")
        public var segmentsVersionMapMemory: String?
        @Named("pri.segments.version_map_memory")
        public var priSegmentsVersionMapMemory: String?
        @Named("segments.fixed_bitset_memory")
        public var segmentsFixedBitsetMemory: String?
        @Named("pri.segments.fixed_bitset_memory")
        public var priSegmentsFixedBitsetMemory: String?
        @Named("warmer.current")
        public var warmerCurrent: String?
        @Named("pri.warmer.current")
        public var priWarmerCurrent: String?
        @Named("warmer.total")
        public var warmerTotal: String?
        @Named("pri.warmer.total")
        public var priWarmerTotal: String?
        @Named("warmer.total_time")
        public var warmerTotalTime: String?
        @Named("pri.warmer.total_time")
        public var priWarmerTotalTime: String?
        @Named("suggest.current")
        public var suggestCurrent: String?
        @Named("pri.suggest.current")
        public var priSuggestCurrent: String?
        @Named("suggest.time")
        public var suggestTime: String?
        @Named("pri.suggest.time")
        public var priSuggestTime: String?
        @Named("suggest.total")
        public var suggestTotal: String?
        @Named("pri.suggest.total")
        public var priSuggestTotal: String?
        @Named("memory.total")
        public var memoryTotal: String?
        @Named("pri.memory.total")
        public var priMemoryTotal: String?
        @Named("search.throttled")
        public var searchThrottled: String?
        @Named("bulk.total_operations")
        public var bulkTotalOperations: String?
        @Named("pri.bulk.total_operations")
        public var priBulkTotalOperations: String?
        @Named("bulk.total_time")
        public var bulkTotalTime: String?
        @Named("pri.bulk.total_time")
        public var priBulkTotalTime: String?
        @Named("bulk.total_size_in_bytes")
        public var bulkTotalSizeInBytes: String?
        @Named("pri.bulk.total_size_in_bytes")
        public var priBulkTotalSizeInBytes: String?
        @Named("bulk.avg_time")
        public var bulkAvgTime: String?
        @Named("pri.bulk.avg_time")
        public var priBulkAvgTime: String?
        @Named("bulk.avg_size_in_bytes")
        public var bulkAvgSizeInBytes: String?
        @Named("pri.bulk.avg_size_in_bytes")
        public var priBulkAvgSizeInBytes: String?

        @inline(never)
        public init(
            health: String? = nil,
            status: String? = nil,
            index: String? = nil,
            uuid: String? = nil,
            pri: String? = nil,
            rep: String? = nil,
            docsCount: Elastic.Elasticsearch.CatIndicesIndicesRecord.DocsCount? = nil,
            docsDeleted: Elastic.Elasticsearch.CatIndicesIndicesRecord.DocsDeleted? = nil,
            creationDate: String? = nil,
            creationDateString: String? = nil,
            storeSize: Elastic.Elasticsearch.CatIndicesIndicesRecord.StoreSize? = nil,
            priStoreSize: Elastic.Elasticsearch.CatIndicesIndicesRecord.PriStoreSize? = nil,
            datasetSize: Elastic.Elasticsearch.CatIndicesIndicesRecord.DatasetSize? = nil,
            completionSize: String? = nil,
            priCompletionSize: String? = nil,
            fielddataMemorySize: String? = nil,
            priFielddataMemorySize: String? = nil,
            fielddataEvictions: String? = nil,
            priFielddataEvictions: String? = nil,
            queryCacheMemorySize: String? = nil,
            priQueryCacheMemorySize: String? = nil,
            queryCacheEvictions: String? = nil,
            priQueryCacheEvictions: String? = nil,
            requestCacheMemorySize: String? = nil,
            priRequestCacheMemorySize: String? = nil,
            requestCacheEvictions: String? = nil,
            priRequestCacheEvictions: String? = nil,
            requestCacheHitCount: String? = nil,
            priRequestCacheHitCount: String? = nil,
            requestCacheMissCount: String? = nil,
            priRequestCacheMissCount: String? = nil,
            flushTotal: String? = nil,
            priFlushTotal: String? = nil,
            flushTotalTime: String? = nil,
            priFlushTotalTime: String? = nil,
            getCurrent: String? = nil,
            priGetCurrent: String? = nil,
            getTime: String? = nil,
            priGetTime: String? = nil,
            getTotal: String? = nil,
            priGetTotal: String? = nil,
            getExistsTime: String? = nil,
            priGetExistsTime: String? = nil,
            getExistsTotal: String? = nil,
            priGetExistsTotal: String? = nil,
            getMissingTime: String? = nil,
            priGetMissingTime: String? = nil,
            getMissingTotal: String? = nil,
            priGetMissingTotal: String? = nil,
            indexingDeleteCurrent: String? = nil,
            priIndexingDeleteCurrent: String? = nil,
            indexingDeleteTime: String? = nil,
            priIndexingDeleteTime: String? = nil,
            indexingDeleteTotal: String? = nil,
            priIndexingDeleteTotal: String? = nil,
            indexingIndexCurrent: String? = nil,
            priIndexingIndexCurrent: String? = nil,
            indexingIndexTime: String? = nil,
            priIndexingIndexTime: String? = nil,
            indexingIndexTotal: String? = nil,
            priIndexingIndexTotal: String? = nil,
            indexingIndexFailed: String? = nil,
            priIndexingIndexFailed: String? = nil,
            mergesCurrent: String? = nil,
            priMergesCurrent: String? = nil,
            mergesCurrentDocs: String? = nil,
            priMergesCurrentDocs: String? = nil,
            mergesCurrentSize: String? = nil,
            priMergesCurrentSize: String? = nil,
            mergesTotal: String? = nil,
            priMergesTotal: String? = nil,
            mergesTotalDocs: String? = nil,
            priMergesTotalDocs: String? = nil,
            mergesTotalSize: String? = nil,
            priMergesTotalSize: String? = nil,
            mergesTotalTime: String? = nil,
            priMergesTotalTime: String? = nil,
            refreshTotal: String? = nil,
            priRefreshTotal: String? = nil,
            refreshTime: String? = nil,
            priRefreshTime: String? = nil,
            refreshExternalTotal: String? = nil,
            priRefreshExternalTotal: String? = nil,
            refreshExternalTime: String? = nil,
            priRefreshExternalTime: String? = nil,
            refreshListeners: String? = nil,
            priRefreshListeners: String? = nil,
            searchFetchCurrent: String? = nil,
            priSearchFetchCurrent: String? = nil,
            searchFetchTime: String? = nil,
            priSearchFetchTime: String? = nil,
            searchFetchTotal: String? = nil,
            priSearchFetchTotal: String? = nil,
            searchOpenContexts: String? = nil,
            priSearchOpenContexts: String? = nil,
            searchQueryCurrent: String? = nil,
            priSearchQueryCurrent: String? = nil,
            searchQueryTime: String? = nil,
            priSearchQueryTime: String? = nil,
            searchQueryTotal: String? = nil,
            priSearchQueryTotal: String? = nil,
            searchScrollCurrent: String? = nil,
            priSearchScrollCurrent: String? = nil,
            searchScrollTime: String? = nil,
            priSearchScrollTime: String? = nil,
            searchScrollTotal: String? = nil,
            priSearchScrollTotal: String? = nil,
            segmentsCount: String? = nil,
            priSegmentsCount: String? = nil,
            segmentsMemory: String? = nil,
            priSegmentsMemory: String? = nil,
            segmentsIndexWriterMemory: String? = nil,
            priSegmentsIndexWriterMemory: String? = nil,
            segmentsVersionMapMemory: String? = nil,
            priSegmentsVersionMapMemory: String? = nil,
            segmentsFixedBitsetMemory: String? = nil,
            priSegmentsFixedBitsetMemory: String? = nil,
            warmerCurrent: String? = nil,
            priWarmerCurrent: String? = nil,
            warmerTotal: String? = nil,
            priWarmerTotal: String? = nil,
            warmerTotalTime: String? = nil,
            priWarmerTotalTime: String? = nil,
            suggestCurrent: String? = nil,
            priSuggestCurrent: String? = nil,
            suggestTime: String? = nil,
            priSuggestTime: String? = nil,
            suggestTotal: String? = nil,
            priSuggestTotal: String? = nil,
            memoryTotal: String? = nil,
            priMemoryTotal: String? = nil,
            searchThrottled: String? = nil,
            bulkTotalOperations: String? = nil,
            priBulkTotalOperations: String? = nil,
            bulkTotalTime: String? = nil,
            priBulkTotalTime: String? = nil,
            bulkTotalSizeInBytes: String? = nil,
            priBulkTotalSizeInBytes: String? = nil,
            bulkAvgTime: String? = nil,
            priBulkAvgTime: String? = nil,
            bulkAvgSizeInBytes: String? = nil,
            priBulkAvgSizeInBytes: String? = nil
        ) {
            self.health = health
            self.status = status
            self.index = index
            self.uuid = uuid
            self.pri = pri
            self.rep = rep
            self.docsCount = docsCount
            self.docsDeleted = docsDeleted
            self.creationDate = creationDate
            self.creationDateString = creationDateString
            self.storeSize = storeSize
            self.priStoreSize = priStoreSize
            self.datasetSize = datasetSize
            self.completionSize = completionSize
            self.priCompletionSize = priCompletionSize
            self.fielddataMemorySize = fielddataMemorySize
            self.priFielddataMemorySize = priFielddataMemorySize
            self.fielddataEvictions = fielddataEvictions
            self.priFielddataEvictions = priFielddataEvictions
            self.queryCacheMemorySize = queryCacheMemorySize
            self.priQueryCacheMemorySize = priQueryCacheMemorySize
            self.queryCacheEvictions = queryCacheEvictions
            self.priQueryCacheEvictions = priQueryCacheEvictions
            self.requestCacheMemorySize = requestCacheMemorySize
            self.priRequestCacheMemorySize = priRequestCacheMemorySize
            self.requestCacheEvictions = requestCacheEvictions
            self.priRequestCacheEvictions = priRequestCacheEvictions
            self.requestCacheHitCount = requestCacheHitCount
            self.priRequestCacheHitCount = priRequestCacheHitCount
            self.requestCacheMissCount = requestCacheMissCount
            self.priRequestCacheMissCount = priRequestCacheMissCount
            self.flushTotal = flushTotal
            self.priFlushTotal = priFlushTotal
            self.flushTotalTime = flushTotalTime
            self.priFlushTotalTime = priFlushTotalTime
            self.getCurrent = getCurrent
            self.priGetCurrent = priGetCurrent
            self.getTime = getTime
            self.priGetTime = priGetTime
            self.getTotal = getTotal
            self.priGetTotal = priGetTotal
            self.getExistsTime = getExistsTime
            self.priGetExistsTime = priGetExistsTime
            self.getExistsTotal = getExistsTotal
            self.priGetExistsTotal = priGetExistsTotal
            self.getMissingTime = getMissingTime
            self.priGetMissingTime = priGetMissingTime
            self.getMissingTotal = getMissingTotal
            self.priGetMissingTotal = priGetMissingTotal
            self.indexingDeleteCurrent = indexingDeleteCurrent
            self.priIndexingDeleteCurrent = priIndexingDeleteCurrent
            self.indexingDeleteTime = indexingDeleteTime
            self.priIndexingDeleteTime = priIndexingDeleteTime
            self.indexingDeleteTotal = indexingDeleteTotal
            self.priIndexingDeleteTotal = priIndexingDeleteTotal
            self.indexingIndexCurrent = indexingIndexCurrent
            self.priIndexingIndexCurrent = priIndexingIndexCurrent
            self.indexingIndexTime = indexingIndexTime
            self.priIndexingIndexTime = priIndexingIndexTime
            self.indexingIndexTotal = indexingIndexTotal
            self.priIndexingIndexTotal = priIndexingIndexTotal
            self.indexingIndexFailed = indexingIndexFailed
            self.priIndexingIndexFailed = priIndexingIndexFailed
            self.mergesCurrent = mergesCurrent
            self.priMergesCurrent = priMergesCurrent
            self.mergesCurrentDocs = mergesCurrentDocs
            self.priMergesCurrentDocs = priMergesCurrentDocs
            self.mergesCurrentSize = mergesCurrentSize
            self.priMergesCurrentSize = priMergesCurrentSize
            self.mergesTotal = mergesTotal
            self.priMergesTotal = priMergesTotal
            self.mergesTotalDocs = mergesTotalDocs
            self.priMergesTotalDocs = priMergesTotalDocs
            self.mergesTotalSize = mergesTotalSize
            self.priMergesTotalSize = priMergesTotalSize
            self.mergesTotalTime = mergesTotalTime
            self.priMergesTotalTime = priMergesTotalTime
            self.refreshTotal = refreshTotal
            self.priRefreshTotal = priRefreshTotal
            self.refreshTime = refreshTime
            self.priRefreshTime = priRefreshTime
            self.refreshExternalTotal = refreshExternalTotal
            self.priRefreshExternalTotal = priRefreshExternalTotal
            self.refreshExternalTime = refreshExternalTime
            self.priRefreshExternalTime = priRefreshExternalTime
            self.refreshListeners = refreshListeners
            self.priRefreshListeners = priRefreshListeners
            self.searchFetchCurrent = searchFetchCurrent
            self.priSearchFetchCurrent = priSearchFetchCurrent
            self.searchFetchTime = searchFetchTime
            self.priSearchFetchTime = priSearchFetchTime
            self.searchFetchTotal = searchFetchTotal
            self.priSearchFetchTotal = priSearchFetchTotal
            self.searchOpenContexts = searchOpenContexts
            self.priSearchOpenContexts = priSearchOpenContexts
            self.searchQueryCurrent = searchQueryCurrent
            self.priSearchQueryCurrent = priSearchQueryCurrent
            self.searchQueryTime = searchQueryTime
            self.priSearchQueryTime = priSearchQueryTime
            self.searchQueryTotal = searchQueryTotal
            self.priSearchQueryTotal = priSearchQueryTotal
            self.searchScrollCurrent = searchScrollCurrent
            self.priSearchScrollCurrent = priSearchScrollCurrent
            self.searchScrollTime = searchScrollTime
            self.priSearchScrollTime = priSearchScrollTime
            self.searchScrollTotal = searchScrollTotal
            self.priSearchScrollTotal = priSearchScrollTotal
            self.segmentsCount = segmentsCount
            self.priSegmentsCount = priSegmentsCount
            self.segmentsMemory = segmentsMemory
            self.priSegmentsMemory = priSegmentsMemory
            self.segmentsIndexWriterMemory = segmentsIndexWriterMemory
            self.priSegmentsIndexWriterMemory = priSegmentsIndexWriterMemory
            self.segmentsVersionMapMemory = segmentsVersionMapMemory
            self.priSegmentsVersionMapMemory = priSegmentsVersionMapMemory
            self.segmentsFixedBitsetMemory = segmentsFixedBitsetMemory
            self.priSegmentsFixedBitsetMemory = priSegmentsFixedBitsetMemory
            self.warmerCurrent = warmerCurrent
            self.priWarmerCurrent = priWarmerCurrent
            self.warmerTotal = warmerTotal
            self.priWarmerTotal = priWarmerTotal
            self.warmerTotalTime = warmerTotalTime
            self.priWarmerTotalTime = priWarmerTotalTime
            self.suggestCurrent = suggestCurrent
            self.priSuggestCurrent = priSuggestCurrent
            self.suggestTime = suggestTime
            self.priSuggestTime = priSuggestTime
            self.suggestTotal = suggestTotal
            self.priSuggestTotal = priSuggestTotal
            self.memoryTotal = memoryTotal
            self.priMemoryTotal = priMemoryTotal
            self.searchThrottled = searchThrottled
            self.bulkTotalOperations = bulkTotalOperations
            self.priBulkTotalOperations = priBulkTotalOperations
            self.bulkTotalTime = bulkTotalTime
            self.priBulkTotalTime = priBulkTotalTime
            self.bulkTotalSizeInBytes = bulkTotalSizeInBytes
            self.priBulkTotalSizeInBytes = priBulkTotalSizeInBytes
            self.bulkAvgTime = bulkAvgTime
            self.priBulkAvgTime = priBulkAvgTime
            self.bulkAvgSizeInBytes = bulkAvgSizeInBytes
            self.priBulkAvgSizeInBytes = priBulkAvgSizeInBytes
        }
    }
}

extension Elastic.Elasticsearch.CatIndicesIndicesRecord.DocsCount {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatIndicesIndicesRecord.DocsDeleted {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatIndicesIndicesRecord.StoreSize {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatIndicesIndicesRecord.PriStoreSize {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatIndicesIndicesRecord.DatasetSize {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatIndicesIndicesRecord {
    public enum DocsCount: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatIndicesIndicesRecord {
    public enum DocsDeleted: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatIndicesIndicesRecord {
    public enum StoreSize: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatIndicesIndicesRecord {
    public enum PriStoreSize: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatIndicesIndicesRecord {
    public enum DatasetSize: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}
