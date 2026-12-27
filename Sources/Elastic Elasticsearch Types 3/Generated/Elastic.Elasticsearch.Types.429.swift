public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsOsqDenseVectorAutoCalibration: Hashable, Sendable, JSON.Coded {
        public var calibrated: Bool
        public var numberOfVectors: Int64
        public var sizeInBytes: Int64
        public var numberOfSegments: Int64
        public let type: Elastic.Elasticsearch.ClusterStatsOsqDenseVectorAutoCalibration.TypeValue
        public var size: Elastic.Elasticsearch.ByteSize?
        public var parameters: Elastic.Elasticsearch.IndicesSegmentsOsqSegmentAutoCalibrationParameters?

        public init(
            calibrated: Bool,
            numberOfVectors: Int64,
            sizeInBytes: Int64,
            numberOfSegments: Int64,
            size: Elastic.Elasticsearch.ByteSize? = nil,
            parameters: Elastic.Elasticsearch.IndicesSegmentsOsqSegmentAutoCalibrationParameters? = nil
        ) {
            self.calibrated = calibrated
            self.numberOfVectors = numberOfVectors
            self.sizeInBytes = sizeInBytes
            self.numberOfSegments = numberOfSegments
            self.size = size
            self.parameters = parameters
            self.type = .osq
        }

        private init(
            calibrated: Bool,
            numberOfVectors: Int64,
            sizeInBytes: Int64,
            numberOfSegments: Int64,
            type: Elastic.Elasticsearch.ClusterStatsOsqDenseVectorAutoCalibration.TypeValue,
            size: Elastic.Elasticsearch.ByteSize?,
            parameters: Elastic.Elasticsearch.IndicesSegmentsOsqSegmentAutoCalibrationParameters?
        ) {
            self.calibrated = calibrated
            self.numberOfVectors = numberOfVectors
            self.sizeInBytes = sizeInBytes
            self.numberOfSegments = numberOfSegments
            self.type = type
            self.size = size
            self.parameters = parameters
        }
    }
}

extension Elastic.Elasticsearch.ClusterStatsOsqDenseVectorAutoCalibration.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.ClusterStatsOsqDenseVectorAutoCalibration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case osq
    }
}
