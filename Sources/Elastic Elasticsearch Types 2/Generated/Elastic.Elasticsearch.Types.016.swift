import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatNodesNodesRecord: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var pid: String?
        public var ip: String?
        public var port: String?
        public var httpAddress: String?
        public var version: String?
        public var flavor: String?
        public var type: String?
        public var build: String?
        public var jdk: String?
        @Named("disk.total")
        public var diskTotal: Elastic.Elasticsearch.ByteSize?
        @Named("disk.used")
        public var diskUsed: Elastic.Elasticsearch.ByteSize?
        @Named("disk.avail")
        public var diskAvail: Elastic.Elasticsearch.ByteSize?
        @Named("disk.used_percent")
        public var diskUsedPercent: Elastic.Elasticsearch.Percentage?
        @Named("heap.current")
        public var heapCurrent: String?
        @Named("heap.percent")
        public var heapPercent: Elastic.Elasticsearch.Percentage?
        @Named("heap.max")
        public var heapMax: String?
        @Named("ram.current")
        public var ramCurrent: String?
        @Named("ram.percent")
        public var ramPercent: Elastic.Elasticsearch.Percentage?
        @Named("ram.max")
        public var ramMax: String?
        @Named("file_desc.current")
        public var fileDescCurrent: String?
        @Named("file_desc.percent")
        public var fileDescPercent: Elastic.Elasticsearch.Percentage?
        @Named("file_desc.max")
        public var fileDescMax: String?
        public var cpu: String?
        @Named("load_1m")
        public var load1M: String?
        @Named("load_5m")
        public var load5M: String?
        @Named("load_15m")
        public var load15M: String?
        public var availableProcessors: String?
        public var uptime: String?
        @Named("node.role")
        public var nodeRole: String?
        public var master: String?
        public var name: String?
        @Named("completion.size")
        public var completionSize: String?
        @Named("fielddata.memory_size")
        public var fielddataMemorySize: String?
        @Named("fielddata.evictions")
        public var fielddataEvictions: String?
        @Named("query_cache.memory_size")
        public var queryCacheMemorySize: String?
        @Named("query_cache.evictions")
        public var queryCacheEvictions: String?
        @Named("query_cache.hit_count")
        public var queryCacheHitCount: String?
        @Named("query_cache.miss_count")
        public var queryCacheMissCount: String?
        @Named("request_cache.memory_size")
        public var requestCacheMemorySize: String?
        @Named("request_cache.evictions")
        public var requestCacheEvictions: String?
        @Named("request_cache.hit_count")
        public var requestCacheHitCount: String?
        @Named("request_cache.miss_count")
        public var requestCacheMissCount: String?
        @Named("flush.total")
        public var flushTotal: String?
        @Named("flush.total_time")
        public var flushTotalTime: String?
        @Named("get.current")
        public var getCurrent: String?
        @Named("get.time")
        public var getTime: String?
        @Named("get.total")
        public var getTotal: String?
        @Named("get.exists_time")
        public var getExistsTime: String?
        @Named("get.exists_total")
        public var getExistsTotal: String?
        @Named("get.missing_time")
        public var getMissingTime: String?
        @Named("get.missing_total")
        public var getMissingTotal: String?
        @Named("indexing.delete_current")
        public var indexingDeleteCurrent: String?
        @Named("indexing.delete_time")
        public var indexingDeleteTime: String?
        @Named("indexing.delete_total")
        public var indexingDeleteTotal: String?
        @Named("indexing.index_current")
        public var indexingIndexCurrent: String?
        @Named("indexing.index_time")
        public var indexingIndexTime: String?
        @Named("indexing.index_total")
        public var indexingIndexTotal: String?
        @Named("indexing.index_failed")
        public var indexingIndexFailed: String?
        @Named("merges.current")
        public var mergesCurrent: String?
        @Named("merges.current_docs")
        public var mergesCurrentDocs: String?
        @Named("merges.current_size")
        public var mergesCurrentSize: String?
        @Named("merges.total")
        public var mergesTotal: String?
        @Named("merges.total_docs")
        public var mergesTotalDocs: String?
        @Named("merges.total_size")
        public var mergesTotalSize: String?
        @Named("merges.total_time")
        public var mergesTotalTime: String?
        @Named("refresh.total")
        public var refreshTotal: String?
        @Named("refresh.time")
        public var refreshTime: String?
        @Named("refresh.external_total")
        public var refreshExternalTotal: String?
        @Named("refresh.external_time")
        public var refreshExternalTime: String?
        @Named("refresh.listeners")
        public var refreshListeners: String?
        @Named("script.compilations")
        public var scriptCompilations: String?
        @Named("script.cache_evictions")
        public var scriptCacheEvictions: String?
        @Named("script.compilation_limit_triggered")
        public var scriptCompilationLimitTriggered: String?
        @Named("search.fetch_current")
        public var searchFetchCurrent: String?
        @Named("search.fetch_time")
        public var searchFetchTime: String?
        @Named("search.fetch_total")
        public var searchFetchTotal: String?
        @Named("search.open_contexts")
        public var searchOpenContexts: String?
        @Named("search.query_current")
        public var searchQueryCurrent: String?
        @Named("search.query_time")
        public var searchQueryTime: String?
        @Named("search.query_total")
        public var searchQueryTotal: String?
        @Named("search.scroll_current")
        public var searchScrollCurrent: String?
        @Named("search.scroll_time")
        public var searchScrollTime: String?
        @Named("search.scroll_total")
        public var searchScrollTotal: String?
        @Named("segments.count")
        public var segmentsCount: String?
        @Named("segments.memory")
        public var segmentsMemory: String?
        @Named("segments.index_writer_memory")
        public var segmentsIndexWriterMemory: String?
        @Named("segments.version_map_memory")
        public var segmentsVersionMapMemory: String?
        @Named("segments.fixed_bitset_memory")
        public var segmentsFixedBitsetMemory: String?
        @Named("suggest.current")
        public var suggestCurrent: String?
        @Named("suggest.time")
        public var suggestTime: String?
        @Named("suggest.total")
        public var suggestTotal: String?
        @Named("bulk.total_operations")
        public var bulkTotalOperations: String?
        @Named("bulk.total_time")
        public var bulkTotalTime: String?
        @Named("bulk.total_size_in_bytes")
        public var bulkTotalSizeInBytes: String?
        @Named("bulk.avg_time")
        public var bulkAvgTime: String?
        @Named("bulk.avg_size_in_bytes")
        public var bulkAvgSizeInBytes: String?

        @inline(never)
        public init(
            id: String? = nil,
            pid: String? = nil,
            ip: String? = nil,
            port: String? = nil,
            httpAddress: String? = nil,
            version: String? = nil,
            flavor: String? = nil,
            type: String? = nil,
            build: String? = nil,
            jdk: String? = nil,
            diskTotal: Elastic.Elasticsearch.ByteSize? = nil,
            diskUsed: Elastic.Elasticsearch.ByteSize? = nil,
            diskAvail: Elastic.Elasticsearch.ByteSize? = nil,
            diskUsedPercent: Elastic.Elasticsearch.Percentage? = nil,
            heapCurrent: String? = nil,
            heapPercent: Elastic.Elasticsearch.Percentage? = nil,
            heapMax: String? = nil,
            ramCurrent: String? = nil,
            ramPercent: Elastic.Elasticsearch.Percentage? = nil,
            ramMax: String? = nil,
            fileDescCurrent: String? = nil,
            fileDescPercent: Elastic.Elasticsearch.Percentage? = nil,
            fileDescMax: String? = nil,
            cpu: String? = nil,
            load1M: String? = nil,
            load5M: String? = nil,
            load15M: String? = nil,
            availableProcessors: String? = nil,
            uptime: String? = nil,
            nodeRole: String? = nil,
            master: String? = nil,
            name: String? = nil,
            completionSize: String? = nil,
            fielddataMemorySize: String? = nil,
            fielddataEvictions: String? = nil,
            queryCacheMemorySize: String? = nil,
            queryCacheEvictions: String? = nil,
            queryCacheHitCount: String? = nil,
            queryCacheMissCount: String? = nil,
            requestCacheMemorySize: String? = nil,
            requestCacheEvictions: String? = nil,
            requestCacheHitCount: String? = nil,
            requestCacheMissCount: String? = nil,
            flushTotal: String? = nil,
            flushTotalTime: String? = nil,
            getCurrent: String? = nil,
            getTime: String? = nil,
            getTotal: String? = nil,
            getExistsTime: String? = nil,
            getExistsTotal: String? = nil,
            getMissingTime: String? = nil,
            getMissingTotal: String? = nil,
            indexingDeleteCurrent: String? = nil,
            indexingDeleteTime: String? = nil,
            indexingDeleteTotal: String? = nil,
            indexingIndexCurrent: String? = nil,
            indexingIndexTime: String? = nil,
            indexingIndexTotal: String? = nil,
            indexingIndexFailed: String? = nil,
            mergesCurrent: String? = nil,
            mergesCurrentDocs: String? = nil,
            mergesCurrentSize: String? = nil,
            mergesTotal: String? = nil,
            mergesTotalDocs: String? = nil,
            mergesTotalSize: String? = nil,
            mergesTotalTime: String? = nil,
            refreshTotal: String? = nil,
            refreshTime: String? = nil,
            refreshExternalTotal: String? = nil,
            refreshExternalTime: String? = nil,
            refreshListeners: String? = nil,
            scriptCompilations: String? = nil,
            scriptCacheEvictions: String? = nil,
            scriptCompilationLimitTriggered: String? = nil,
            searchFetchCurrent: String? = nil,
            searchFetchTime: String? = nil,
            searchFetchTotal: String? = nil,
            searchOpenContexts: String? = nil,
            searchQueryCurrent: String? = nil,
            searchQueryTime: String? = nil,
            searchQueryTotal: String? = nil,
            searchScrollCurrent: String? = nil,
            searchScrollTime: String? = nil,
            searchScrollTotal: String? = nil,
            segmentsCount: String? = nil,
            segmentsMemory: String? = nil,
            segmentsIndexWriterMemory: String? = nil,
            segmentsVersionMapMemory: String? = nil,
            segmentsFixedBitsetMemory: String? = nil,
            suggestCurrent: String? = nil,
            suggestTime: String? = nil,
            suggestTotal: String? = nil,
            bulkTotalOperations: String? = nil,
            bulkTotalTime: String? = nil,
            bulkTotalSizeInBytes: String? = nil,
            bulkAvgTime: String? = nil,
            bulkAvgSizeInBytes: String? = nil
        ) {
            self.id = id
            self.pid = pid
            self.ip = ip
            self.port = port
            self.httpAddress = httpAddress
            self.version = version
            self.flavor = flavor
            self.type = type
            self.build = build
            self.jdk = jdk
            self.diskTotal = diskTotal
            self.diskUsed = diskUsed
            self.diskAvail = diskAvail
            self.diskUsedPercent = diskUsedPercent
            self.heapCurrent = heapCurrent
            self.heapPercent = heapPercent
            self.heapMax = heapMax
            self.ramCurrent = ramCurrent
            self.ramPercent = ramPercent
            self.ramMax = ramMax
            self.fileDescCurrent = fileDescCurrent
            self.fileDescPercent = fileDescPercent
            self.fileDescMax = fileDescMax
            self.cpu = cpu
            self.load1M = load1M
            self.load5M = load5M
            self.load15M = load15M
            self.availableProcessors = availableProcessors
            self.uptime = uptime
            self.nodeRole = nodeRole
            self.master = master
            self.name = name
            self.completionSize = completionSize
            self.fielddataMemorySize = fielddataMemorySize
            self.fielddataEvictions = fielddataEvictions
            self.queryCacheMemorySize = queryCacheMemorySize
            self.queryCacheEvictions = queryCacheEvictions
            self.queryCacheHitCount = queryCacheHitCount
            self.queryCacheMissCount = queryCacheMissCount
            self.requestCacheMemorySize = requestCacheMemorySize
            self.requestCacheEvictions = requestCacheEvictions
            self.requestCacheHitCount = requestCacheHitCount
            self.requestCacheMissCount = requestCacheMissCount
            self.flushTotal = flushTotal
            self.flushTotalTime = flushTotalTime
            self.getCurrent = getCurrent
            self.getTime = getTime
            self.getTotal = getTotal
            self.getExistsTime = getExistsTime
            self.getExistsTotal = getExistsTotal
            self.getMissingTime = getMissingTime
            self.getMissingTotal = getMissingTotal
            self.indexingDeleteCurrent = indexingDeleteCurrent
            self.indexingDeleteTime = indexingDeleteTime
            self.indexingDeleteTotal = indexingDeleteTotal
            self.indexingIndexCurrent = indexingIndexCurrent
            self.indexingIndexTime = indexingIndexTime
            self.indexingIndexTotal = indexingIndexTotal
            self.indexingIndexFailed = indexingIndexFailed
            self.mergesCurrent = mergesCurrent
            self.mergesCurrentDocs = mergesCurrentDocs
            self.mergesCurrentSize = mergesCurrentSize
            self.mergesTotal = mergesTotal
            self.mergesTotalDocs = mergesTotalDocs
            self.mergesTotalSize = mergesTotalSize
            self.mergesTotalTime = mergesTotalTime
            self.refreshTotal = refreshTotal
            self.refreshTime = refreshTime
            self.refreshExternalTotal = refreshExternalTotal
            self.refreshExternalTime = refreshExternalTime
            self.refreshListeners = refreshListeners
            self.scriptCompilations = scriptCompilations
            self.scriptCacheEvictions = scriptCacheEvictions
            self.scriptCompilationLimitTriggered = scriptCompilationLimitTriggered
            self.searchFetchCurrent = searchFetchCurrent
            self.searchFetchTime = searchFetchTime
            self.searchFetchTotal = searchFetchTotal
            self.searchOpenContexts = searchOpenContexts
            self.searchQueryCurrent = searchQueryCurrent
            self.searchQueryTime = searchQueryTime
            self.searchQueryTotal = searchQueryTotal
            self.searchScrollCurrent = searchScrollCurrent
            self.searchScrollTime = searchScrollTime
            self.searchScrollTotal = searchScrollTotal
            self.segmentsCount = segmentsCount
            self.segmentsMemory = segmentsMemory
            self.segmentsIndexWriterMemory = segmentsIndexWriterMemory
            self.segmentsVersionMapMemory = segmentsVersionMapMemory
            self.segmentsFixedBitsetMemory = segmentsFixedBitsetMemory
            self.suggestCurrent = suggestCurrent
            self.suggestTime = suggestTime
            self.suggestTotal = suggestTotal
            self.bulkTotalOperations = bulkTotalOperations
            self.bulkTotalTime = bulkTotalTime
            self.bulkTotalSizeInBytes = bulkTotalSizeInBytes
            self.bulkAvgTime = bulkAvgTime
            self.bulkAvgSizeInBytes = bulkAvgSizeInBytes
        }
    }
}
