public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingDenseVectorIndexOptions: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.MappingDenseVectorIndexOptions.TypeValue
        public var confidenceInterval: Double?
        public var efConstruction: Int64?
        public var m: Int64?
        public var rescoreVector: Elastic.Elasticsearch.MappingDenseVectorIndexOptionsRescoreVector?
        public var onDiskRescore: Bool?
        public var onDiskMerge: Bool?
        public var flatIndexThreshold: Int64?
        public var clusterSize: Int64?
        public var defaultVisitPercentage: Double?
        public var bits: Int64?
        public var precondition: Bool?
        public var autoCalibrate: Bool?

        public init(
            type: Elastic.Elasticsearch.MappingDenseVectorIndexOptions.TypeValue,
            confidenceInterval: Double? = nil,
            efConstruction: Int64? = nil,
            m: Int64? = nil,
            rescoreVector: Elastic.Elasticsearch.MappingDenseVectorIndexOptionsRescoreVector? = nil,
            onDiskRescore: Bool? = nil,
            onDiskMerge: Bool? = nil,
            flatIndexThreshold: Int64? = nil,
            clusterSize: Int64? = nil,
            defaultVisitPercentage: Double? = nil,
            bits: Int64? = nil,
            precondition: Bool? = nil,
            autoCalibrate: Bool? = nil
        ) {
            self.type = type
            self.confidenceInterval = confidenceInterval
            self.efConstruction = efConstruction
            self.m = m
            self.rescoreVector = rescoreVector
            self.onDiskRescore = onDiskRescore
            self.onDiskMerge = onDiskMerge
            self.flatIndexThreshold = flatIndexThreshold
            self.clusterSize = clusterSize
            self.defaultVisitPercentage = defaultVisitPercentage
            self.bits = bits
            self.precondition = precondition
            self.autoCalibrate = autoCalibrate
        }
    }
}

extension Elastic.Elasticsearch.MappingDenseVectorIndexOptions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bbq_flat": .bbqFlat
            case "bbq_hnsw": .bbqHnsw
            case "bbq_disk": .bbqDisk
            case "flat": .flat
            case "hnsw": .hnsw
            case "int4_flat": .int4Flat
            case "int4_hnsw": .int4Hnsw
            case "int8_flat": .int8Flat
            case "int8_hnsw": .int8Hnsw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bbqFlat: "bbq_flat"
        case .bbqHnsw: "bbq_hnsw"
        case .bbqDisk: "bbq_disk"
        case .flat: "flat"
        case .hnsw: "hnsw"
        case .int4Flat: "int4_flat"
        case .int4Hnsw: "int4_hnsw"
        case .int8Flat: "int8_flat"
        case .int8Hnsw: "int8_hnsw"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingDenseVectorIndexOptions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bbqFlat
        case bbqHnsw
        case bbqDisk
        case flat
        case hnsw
        case int4Flat
        case int4Hnsw
        case int8Flat
        case int8Hnsw
        case other(String)
    }
}
