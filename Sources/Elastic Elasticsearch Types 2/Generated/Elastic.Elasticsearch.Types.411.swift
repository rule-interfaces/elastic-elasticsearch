public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageMlInferenceTrainedModelsCount: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var prepackaged: Int64
        public var other: Int64
        public var passThrough: Int64?
        public var regression: Int64?
        public var classification: Int64?
        public var ner: Int64?
        public var textEmbedding: Int64?

        public init(total: Int64, prepackaged: Int64, other: Int64, passThrough: Int64? = nil, regression: Int64? = nil, classification: Int64? = nil, ner: Int64? = nil, textEmbedding: Int64? = nil) {
            self.total = total
            self.prepackaged = prepackaged
            self.other = other
            self.passThrough = passThrough
            self.regression = regression
            self.classification = classification
            self.ner = ner
            self.textEmbedding = textEmbedding
        }
    }
}
