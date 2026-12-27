public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlGetMemoryStatsMemMlStats: Hashable, Sendable, JSON.Coded {
        public var anomalyDetectorsInBytes: Int64
        public var dataFrameAnalyticsInBytes: Int64
        public var maxInBytes: Int64
        public var nativeCodeOverheadInBytes: Int64
        public var nativeInferenceInBytes: Int64
        public var anomalyDetectors: Elastic.Elasticsearch.ByteSize?
        public var dataFrameAnalytics: Elastic.Elasticsearch.ByteSize?
        public var max: Elastic.Elasticsearch.ByteSize?
        public var nativeCodeOverhead: Elastic.Elasticsearch.ByteSize?
        public var nativeInference: Elastic.Elasticsearch.ByteSize?

        public init(
            anomalyDetectorsInBytes: Int64,
            dataFrameAnalyticsInBytes: Int64,
            maxInBytes: Int64,
            nativeCodeOverheadInBytes: Int64,
            nativeInferenceInBytes: Int64,
            anomalyDetectors: Elastic.Elasticsearch.ByteSize? = nil,
            dataFrameAnalytics: Elastic.Elasticsearch.ByteSize? = nil,
            max: Elastic.Elasticsearch.ByteSize? = nil,
            nativeCodeOverhead: Elastic.Elasticsearch.ByteSize? = nil,
            nativeInference: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.anomalyDetectorsInBytes = anomalyDetectorsInBytes
            self.dataFrameAnalyticsInBytes = dataFrameAnalyticsInBytes
            self.maxInBytes = maxInBytes
            self.nativeCodeOverheadInBytes = nativeCodeOverheadInBytes
            self.nativeInferenceInBytes = nativeInferenceInBytes
            self.anomalyDetectors = anomalyDetectors
            self.dataFrameAnalytics = dataFrameAnalytics
            self.max = max
            self.nativeCodeOverhead = nativeCodeOverhead
            self.nativeInference = nativeInference
        }
    }
}
