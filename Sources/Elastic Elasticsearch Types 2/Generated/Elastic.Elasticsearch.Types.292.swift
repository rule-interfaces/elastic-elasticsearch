public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlJobStatistics: Hashable, Sendable, JSON.Coded {
        public var avg: Double
        public var max: Double
        public var min: Double
        public var total: Double

        public init(avg: Double, max: Double, min: Double, total: Double) {
            self.avg = avg
            self.max = max
            self.min = min
            self.total = total
        }
    }
}
