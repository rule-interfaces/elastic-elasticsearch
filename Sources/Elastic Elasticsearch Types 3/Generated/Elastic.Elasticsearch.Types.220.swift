public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlModelSizeStats: Hashable, Sendable, JSON.Coded {
        public var bucketAllocationFailuresCount: Int64
        public var jobId: String
        public var logTime: Elastic.Elasticsearch.DateTime
        public var memoryStatus: Elastic.Elasticsearch.MlModelSizeStats.MemoryStatus
        public var modelBytes: Elastic.Elasticsearch.ByteSize
        public var resultType: String
        public var totalByFieldCount: Int64
        public var totalOverFieldCount: Int64
        public var totalPartitionFieldCount: Int64
        public var categorizationStatus: Elastic.Elasticsearch.MlModelSizeStats.CategorizationStatus
        public var categorizedDocCount: Int64
        public var deadCategoryCount: Int64
        public var failedCategoryCount: Int64
        public var frequentCategoryCount: Int64
        public var rareCategoryCount: Int64
        public var totalCategoryCount: Int64
        public var modelBytesExceeded: Elastic.Elasticsearch.ByteSize?
        public var modelBytesMemoryLimit: Elastic.Elasticsearch.ByteSize?
        public var outputMemoryAllocatorBytes: Elastic.Elasticsearch.ByteSize?
        public var peakModelBytes: Elastic.Elasticsearch.ByteSize?
        public var assignmentMemoryBasis: String?
        public var timestamp: Int64?

        public init(
            bucketAllocationFailuresCount: Int64,
            jobId: String,
            logTime: Elastic.Elasticsearch.DateTime,
            memoryStatus: Elastic.Elasticsearch.MlModelSizeStats.MemoryStatus,
            modelBytes: Elastic.Elasticsearch.ByteSize,
            resultType: String,
            totalByFieldCount: Int64,
            totalOverFieldCount: Int64,
            totalPartitionFieldCount: Int64,
            categorizationStatus: Elastic.Elasticsearch.MlModelSizeStats.CategorizationStatus,
            categorizedDocCount: Int64,
            deadCategoryCount: Int64,
            failedCategoryCount: Int64,
            frequentCategoryCount: Int64,
            rareCategoryCount: Int64,
            totalCategoryCount: Int64,
            modelBytesExceeded: Elastic.Elasticsearch.ByteSize? = nil,
            modelBytesMemoryLimit: Elastic.Elasticsearch.ByteSize? = nil,
            outputMemoryAllocatorBytes: Elastic.Elasticsearch.ByteSize? = nil,
            peakModelBytes: Elastic.Elasticsearch.ByteSize? = nil,
            assignmentMemoryBasis: String? = nil,
            timestamp: Int64? = nil
        ) {
            self.bucketAllocationFailuresCount = bucketAllocationFailuresCount
            self.jobId = jobId
            self.logTime = logTime
            self.memoryStatus = memoryStatus
            self.modelBytes = modelBytes
            self.resultType = resultType
            self.totalByFieldCount = totalByFieldCount
            self.totalOverFieldCount = totalOverFieldCount
            self.totalPartitionFieldCount = totalPartitionFieldCount
            self.categorizationStatus = categorizationStatus
            self.categorizedDocCount = categorizedDocCount
            self.deadCategoryCount = deadCategoryCount
            self.failedCategoryCount = failedCategoryCount
            self.frequentCategoryCount = frequentCategoryCount
            self.rareCategoryCount = rareCategoryCount
            self.totalCategoryCount = totalCategoryCount
            self.modelBytesExceeded = modelBytesExceeded
            self.modelBytesMemoryLimit = modelBytesMemoryLimit
            self.outputMemoryAllocatorBytes = outputMemoryAllocatorBytes
            self.peakModelBytes = peakModelBytes
            self.assignmentMemoryBasis = assignmentMemoryBasis
            self.timestamp = timestamp
        }
    }
}

extension Elastic.Elasticsearch.MlModelSizeStats.MemoryStatus {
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

extension Elastic.Elasticsearch.MlModelSizeStats.CategorizationStatus {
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

extension Elastic.Elasticsearch.MlModelSizeStats {
    public enum MemoryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case softLimit
        case hardLimit
        case other(String)
    }
}

extension Elastic.Elasticsearch.MlModelSizeStats {
    public enum CategorizationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case warn
        case other(String)
    }
}
