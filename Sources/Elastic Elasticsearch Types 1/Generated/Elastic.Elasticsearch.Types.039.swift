import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatShardsShardsRecord: Hashable, Sendable, JSON.Coded {
        public var index: String?
        public var shard: String?
        public var prirep: String?
        public var state: String?
        public var docs: Elastic.Elasticsearch.CatShardsShardsRecord.Docs?
        public var store: Elastic.Elasticsearch.CatShardsShardsRecord.Store?
        public var dataset: Elastic.Elasticsearch.CatShardsShardsRecord.Dataset?
        public var ip: Elastic.Elasticsearch.CatShardsShardsRecord.Ip?
        public var id: String?
        public var node: Elastic.Elasticsearch.CatShardsShardsRecord.Node?
        public var syncId: String?
        @Named("unassigned.reason")
        public var unassignedReason: String?
        @Named("unassigned.at")
        public var unassignedAt: String?
        @Named("unassigned.for")
        public var unassignedFor: String?
        @Named("unassigned.details")
        public var unassignedDetails: String?
        @Named("recoverysource.type")
        public var recoverysourceType: String?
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
        @Named("seq_no.max")
        public var seqNoMax: String?
        @Named("seq_no.local_checkpoint")
        public var seqNoLocalCheckpoint: String?
        @Named("seq_no.global_checkpoint")
        public var seqNoGlobalCheckpoint: String?
        @Named("warmer.current")
        public var warmerCurrent: String?
        @Named("warmer.total")
        public var warmerTotal: String?
        @Named("warmer.total_time")
        public var warmerTotalTime: String?
        @Named("path.data")
        public var pathData: String?
        @Named("path.state")
        public var pathState: String?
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
            index: String? = nil,
            shard: String? = nil,
            prirep: String? = nil,
            state: String? = nil,
            docs: Elastic.Elasticsearch.CatShardsShardsRecord.Docs? = nil,
            store: Elastic.Elasticsearch.CatShardsShardsRecord.Store? = nil,
            dataset: Elastic.Elasticsearch.CatShardsShardsRecord.Dataset? = nil,
            ip: Elastic.Elasticsearch.CatShardsShardsRecord.Ip? = nil,
            id: String? = nil,
            node: Elastic.Elasticsearch.CatShardsShardsRecord.Node? = nil,
            syncId: String? = nil,
            unassignedReason: String? = nil,
            unassignedAt: String? = nil,
            unassignedFor: String? = nil,
            unassignedDetails: String? = nil,
            recoverysourceType: String? = nil,
            completionSize: String? = nil,
            fielddataMemorySize: String? = nil,
            fielddataEvictions: String? = nil,
            queryCacheMemorySize: String? = nil,
            queryCacheEvictions: String? = nil,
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
            seqNoMax: String? = nil,
            seqNoLocalCheckpoint: String? = nil,
            seqNoGlobalCheckpoint: String? = nil,
            warmerCurrent: String? = nil,
            warmerTotal: String? = nil,
            warmerTotalTime: String? = nil,
            pathData: String? = nil,
            pathState: String? = nil,
            bulkTotalOperations: String? = nil,
            bulkTotalTime: String? = nil,
            bulkTotalSizeInBytes: String? = nil,
            bulkAvgTime: String? = nil,
            bulkAvgSizeInBytes: String? = nil
        ) {
            self.index = index
            self.shard = shard
            self.prirep = prirep
            self.state = state
            self.docs = docs
            self.store = store
            self.dataset = dataset
            self.ip = ip
            self.id = id
            self.node = node
            self.syncId = syncId
            self.unassignedReason = unassignedReason
            self.unassignedAt = unassignedAt
            self.unassignedFor = unassignedFor
            self.unassignedDetails = unassignedDetails
            self.recoverysourceType = recoverysourceType
            self.completionSize = completionSize
            self.fielddataMemorySize = fielddataMemorySize
            self.fielddataEvictions = fielddataEvictions
            self.queryCacheMemorySize = queryCacheMemorySize
            self.queryCacheEvictions = queryCacheEvictions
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
            self.seqNoMax = seqNoMax
            self.seqNoLocalCheckpoint = seqNoLocalCheckpoint
            self.seqNoGlobalCheckpoint = seqNoGlobalCheckpoint
            self.warmerCurrent = warmerCurrent
            self.warmerTotal = warmerTotal
            self.warmerTotalTime = warmerTotalTime
            self.pathData = pathData
            self.pathState = pathState
            self.bulkTotalOperations = bulkTotalOperations
            self.bulkTotalTime = bulkTotalTime
            self.bulkTotalSizeInBytes = bulkTotalSizeInBytes
            self.bulkAvgTime = bulkAvgTime
            self.bulkAvgSizeInBytes = bulkAvgSizeInBytes
        }
    }
}

extension Elastic.Elasticsearch.CatShardsShardsRecord.Docs {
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

extension Elastic.Elasticsearch.CatShardsShardsRecord.Store {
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

extension Elastic.Elasticsearch.CatShardsShardsRecord.Dataset {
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

extension Elastic.Elasticsearch.CatShardsShardsRecord.Ip {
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

extension Elastic.Elasticsearch.CatShardsShardsRecord.Node {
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

extension Elastic.Elasticsearch.CatShardsShardsRecord {
    public enum Docs: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatShardsShardsRecord {
    public enum Store: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatShardsShardsRecord {
    public enum Dataset: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatShardsShardsRecord {
    public enum Ip: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatShardsShardsRecord {
    public enum Node: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}
