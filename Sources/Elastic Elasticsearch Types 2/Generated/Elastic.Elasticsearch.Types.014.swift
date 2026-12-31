import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatMlJobsJobsRecord: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var state: Elastic.Elasticsearch.CatMlJobsJobsRecord.State?
        public var openedTime: String?
        public var assignmentExplanation: String?
        @Named("data.processed_records")
        public var dataProcessedRecords: String?
        @Named("data.processed_fields")
        public var dataProcessedFields: String?
        @Named("data.input_bytes")
        public var dataInputBytes: Elastic.Elasticsearch.ByteSize?
        @Named("data.input_records")
        public var dataInputRecords: String?
        @Named("data.input_fields")
        public var dataInputFields: String?
        @Named("data.invalid_dates")
        public var dataInvalidDates: String?
        @Named("data.missing_fields")
        public var dataMissingFields: String?
        @Named("data.out_of_order_timestamps")
        public var dataOutOfOrderTimestamps: String?
        @Named("data.empty_buckets")
        public var dataEmptyBuckets: String?
        @Named("data.sparse_buckets")
        public var dataSparseBuckets: String?
        @Named("data.buckets")
        public var dataBuckets: String?
        @Named("data.earliest_record")
        public var dataEarliestRecord: String?
        @Named("data.latest_record")
        public var dataLatestRecord: String?
        @Named("data.last")
        public var dataLast: String?
        @Named("data.last_empty_bucket")
        public var dataLastEmptyBucket: String?
        @Named("data.last_sparse_bucket")
        public var dataLastSparseBucket: String?
        @Named("model.bytes")
        public var modelBytes: Elastic.Elasticsearch.ByteSize?
        @Named("model.memory_status")
        public var modelMemoryStatus: Elastic.Elasticsearch.CatMlJobsJobsRecord.ModelMemoryStatus?
        @Named("model.bytes_exceeded")
        public var modelBytesExceeded: Elastic.Elasticsearch.ByteSize?
        @Named("model.memory_limit")
        public var modelMemoryLimit: String?
        @Named("model.by_fields")
        public var modelByFields: String?
        @Named("model.over_fields")
        public var modelOverFields: String?
        @Named("model.partition_fields")
        public var modelPartitionFields: String?
        @Named("model.bucket_allocation_failures")
        public var modelBucketAllocationFailures: String?
        @Named("model.categorization_status")
        public var modelCategorizationStatus: Elastic.Elasticsearch.CatMlJobsJobsRecord.ModelCategorizationStatus?
        @Named("model.categorized_doc_count")
        public var modelCategorizedDocCount: String?
        @Named("model.total_category_count")
        public var modelTotalCategoryCount: String?
        @Named("model.frequent_category_count")
        public var modelFrequentCategoryCount: String?
        @Named("model.rare_category_count")
        public var modelRareCategoryCount: String?
        @Named("model.dead_category_count")
        public var modelDeadCategoryCount: String?
        @Named("model.failed_category_count")
        public var modelFailedCategoryCount: String?
        @Named("model.log_time")
        public var modelLogTime: String?
        @Named("model.timestamp")
        public var modelTimestamp: String?
        @Named("forecasts.total")
        public var forecastsTotal: String?
        @Named("forecasts.memory.min")
        public var forecastsMemoryMin: String?
        @Named("forecasts.memory.max")
        public var forecastsMemoryMax: String?
        @Named("forecasts.memory.avg")
        public var forecastsMemoryAvg: String?
        @Named("forecasts.memory.total")
        public var forecastsMemoryTotal: String?
        @Named("forecasts.records.min")
        public var forecastsRecordsMin: String?
        @Named("forecasts.records.max")
        public var forecastsRecordsMax: String?
        @Named("forecasts.records.avg")
        public var forecastsRecordsAvg: String?
        @Named("forecasts.records.total")
        public var forecastsRecordsTotal: String?
        @Named("forecasts.time.min")
        public var forecastsTimeMin: String?
        @Named("forecasts.time.max")
        public var forecastsTimeMax: String?
        @Named("forecasts.time.avg")
        public var forecastsTimeAvg: String?
        @Named("forecasts.time.total")
        public var forecastsTimeTotal: String?
        @Named("node.id")
        public var nodeId: String?
        @Named("node.name")
        public var nodeName: String?
        @Named("node.ephemeral_id")
        public var nodeEphemeralId: String?
        @Named("node.address")
        public var nodeAddress: String?
        @Named("buckets.count")
        public var bucketsCount: String?
        @Named("buckets.time.total")
        public var bucketsTimeTotal: String?
        @Named("buckets.time.min")
        public var bucketsTimeMin: String?
        @Named("buckets.time.max")
        public var bucketsTimeMax: String?
        @Named("buckets.time.exp_avg")
        public var bucketsTimeExpAvg: String?
        @Named("buckets.time.exp_avg_hour")
        public var bucketsTimeExpAvgHour: String?

        @inline(never)
        public init(
            id: String? = nil,
            state: Elastic.Elasticsearch.CatMlJobsJobsRecord.State? = nil,
            openedTime: String? = nil,
            assignmentExplanation: String? = nil,
            dataProcessedRecords: String? = nil,
            dataProcessedFields: String? = nil,
            dataInputBytes: Elastic.Elasticsearch.ByteSize? = nil,
            dataInputRecords: String? = nil,
            dataInputFields: String? = nil,
            dataInvalidDates: String? = nil,
            dataMissingFields: String? = nil,
            dataOutOfOrderTimestamps: String? = nil,
            dataEmptyBuckets: String? = nil,
            dataSparseBuckets: String? = nil,
            dataBuckets: String? = nil,
            dataEarliestRecord: String? = nil,
            dataLatestRecord: String? = nil,
            dataLast: String? = nil,
            dataLastEmptyBucket: String? = nil,
            dataLastSparseBucket: String? = nil,
            modelBytes: Elastic.Elasticsearch.ByteSize? = nil,
            modelMemoryStatus: Elastic.Elasticsearch.CatMlJobsJobsRecord.ModelMemoryStatus? = nil,
            modelBytesExceeded: Elastic.Elasticsearch.ByteSize? = nil,
            modelMemoryLimit: String? = nil,
            modelByFields: String? = nil,
            modelOverFields: String? = nil,
            modelPartitionFields: String? = nil,
            modelBucketAllocationFailures: String? = nil,
            modelCategorizationStatus: Elastic.Elasticsearch.CatMlJobsJobsRecord.ModelCategorizationStatus? = nil,
            modelCategorizedDocCount: String? = nil,
            modelTotalCategoryCount: String? = nil,
            modelFrequentCategoryCount: String? = nil,
            modelRareCategoryCount: String? = nil,
            modelDeadCategoryCount: String? = nil,
            modelFailedCategoryCount: String? = nil,
            modelLogTime: String? = nil,
            modelTimestamp: String? = nil,
            forecastsTotal: String? = nil,
            forecastsMemoryMin: String? = nil,
            forecastsMemoryMax: String? = nil,
            forecastsMemoryAvg: String? = nil,
            forecastsMemoryTotal: String? = nil,
            forecastsRecordsMin: String? = nil,
            forecastsRecordsMax: String? = nil,
            forecastsRecordsAvg: String? = nil,
            forecastsRecordsTotal: String? = nil,
            forecastsTimeMin: String? = nil,
            forecastsTimeMax: String? = nil,
            forecastsTimeAvg: String? = nil,
            forecastsTimeTotal: String? = nil,
            nodeId: String? = nil,
            nodeName: String? = nil,
            nodeEphemeralId: String? = nil,
            nodeAddress: String? = nil,
            bucketsCount: String? = nil,
            bucketsTimeTotal: String? = nil,
            bucketsTimeMin: String? = nil,
            bucketsTimeMax: String? = nil,
            bucketsTimeExpAvg: String? = nil,
            bucketsTimeExpAvgHour: String? = nil
        ) {
            self.id = id
            self.state = state
            self.openedTime = openedTime
            self.assignmentExplanation = assignmentExplanation
            self.dataProcessedRecords = dataProcessedRecords
            self.dataProcessedFields = dataProcessedFields
            self.dataInputBytes = dataInputBytes
            self.dataInputRecords = dataInputRecords
            self.dataInputFields = dataInputFields
            self.dataInvalidDates = dataInvalidDates
            self.dataMissingFields = dataMissingFields
            self.dataOutOfOrderTimestamps = dataOutOfOrderTimestamps
            self.dataEmptyBuckets = dataEmptyBuckets
            self.dataSparseBuckets = dataSparseBuckets
            self.dataBuckets = dataBuckets
            self.dataEarliestRecord = dataEarliestRecord
            self.dataLatestRecord = dataLatestRecord
            self.dataLast = dataLast
            self.dataLastEmptyBucket = dataLastEmptyBucket
            self.dataLastSparseBucket = dataLastSparseBucket
            self.modelBytes = modelBytes
            self.modelMemoryStatus = modelMemoryStatus
            self.modelBytesExceeded = modelBytesExceeded
            self.modelMemoryLimit = modelMemoryLimit
            self.modelByFields = modelByFields
            self.modelOverFields = modelOverFields
            self.modelPartitionFields = modelPartitionFields
            self.modelBucketAllocationFailures = modelBucketAllocationFailures
            self.modelCategorizationStatus = modelCategorizationStatus
            self.modelCategorizedDocCount = modelCategorizedDocCount
            self.modelTotalCategoryCount = modelTotalCategoryCount
            self.modelFrequentCategoryCount = modelFrequentCategoryCount
            self.modelRareCategoryCount = modelRareCategoryCount
            self.modelDeadCategoryCount = modelDeadCategoryCount
            self.modelFailedCategoryCount = modelFailedCategoryCount
            self.modelLogTime = modelLogTime
            self.modelTimestamp = modelTimestamp
            self.forecastsTotal = forecastsTotal
            self.forecastsMemoryMin = forecastsMemoryMin
            self.forecastsMemoryMax = forecastsMemoryMax
            self.forecastsMemoryAvg = forecastsMemoryAvg
            self.forecastsMemoryTotal = forecastsMemoryTotal
            self.forecastsRecordsMin = forecastsRecordsMin
            self.forecastsRecordsMax = forecastsRecordsMax
            self.forecastsRecordsAvg = forecastsRecordsAvg
            self.forecastsRecordsTotal = forecastsRecordsTotal
            self.forecastsTimeMin = forecastsTimeMin
            self.forecastsTimeMax = forecastsTimeMax
            self.forecastsTimeAvg = forecastsTimeAvg
            self.forecastsTimeTotal = forecastsTimeTotal
            self.nodeId = nodeId
            self.nodeName = nodeName
            self.nodeEphemeralId = nodeEphemeralId
            self.nodeAddress = nodeAddress
            self.bucketsCount = bucketsCount
            self.bucketsTimeTotal = bucketsTimeTotal
            self.bucketsTimeMin = bucketsTimeMin
            self.bucketsTimeMax = bucketsTimeMax
            self.bucketsTimeExpAvg = bucketsTimeExpAvg
            self.bucketsTimeExpAvgHour = bucketsTimeExpAvgHour
        }
    }
}

extension Elastic.Elasticsearch.CatMlJobsJobsRecord.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closing": .closing
            case "closed": .closed
            case "opened": .opened
            case "failed": .failed
            case "opening": .opening
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closing: "closing"
        case .closed: "closed"
        case .opened: "opened"
        case .failed: "failed"
        case .opening: "opening"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.CatMlJobsJobsRecord.ModelMemoryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "soft_limit": .softLimit
            case "hard_limit": .hardLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .softLimit: "soft_limit"
        case .hardLimit: "hard_limit"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.CatMlJobsJobsRecord.ModelCategorizationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "warn": .warn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .warn: "warn"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.CatMlJobsJobsRecord {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closing
        case closed
        case opened
        case failed
        case opening
        case other(String)
    }
}

extension Elastic.Elasticsearch.CatMlJobsJobsRecord {
    public enum ModelMemoryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case softLimit
        case hardLimit
        case other(String)
    }
}

extension Elastic.Elasticsearch.CatMlJobsJobsRecord {
    public enum ModelCategorizationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case warn
        case other(String)
    }
}
