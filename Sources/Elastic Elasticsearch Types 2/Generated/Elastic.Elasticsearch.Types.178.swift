public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlEvaluateDataFrameConfusionMatrixThreshold: Hashable, Sendable, JSON.Coded {
        public var tp: Int64
        public var fp: Int64
        public var tn: Int64
        public var fn: Int64

        public init(tp: Int64, fp: Int64, tn: Int64, fn: Int64) {
            self.tp = tp
            self.fp = fp
            self.tn = tn
            self.fn = fn
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlEvaluateDataFrameDataframeEvaluationValue: Hashable, Sendable, JSON.Coded {
        public var value: Double

        public init(value: Double) {
            self.value = value
        }
    }
}
