public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalysisFeatureProcessorNGramEncoding: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var nGrams: [Int64]
        public var featurePrefix: String?
        public var length: Int64?
        public var start: Int64?
        public var custom: Bool?

        public init(field: String, nGrams: [Int64], featurePrefix: String? = nil, length: Int64? = nil, start: Int64? = nil, custom: Bool? = nil) {
            self.field = field
            self.nGrams = nGrams
            self.featurePrefix = featurePrefix
            self.length = length
            self.start = start
            self.custom = custom
        }
    }
}
