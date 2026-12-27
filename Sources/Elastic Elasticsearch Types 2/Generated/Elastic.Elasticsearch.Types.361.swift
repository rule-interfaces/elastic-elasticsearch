public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTotalFeatureImportanceStatistics: Hashable, Sendable, JSON.Coded {
        public var meanMagnitude: Double
        public var max: Int64
        public var min: Int64

        public init(meanMagnitude: Double, max: Int64, min: Int64) {
            self.meanMagnitude = meanMagnitude
            self.max = max
            self.min = min
        }
    }
}
