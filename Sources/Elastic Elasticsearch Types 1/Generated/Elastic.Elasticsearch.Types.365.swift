public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsFieldTypes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var count: Int64
        public var indexCount: Int64
        public var indexedVectorCount: Int64?
        public var indexedVectorDimMax: Int64?
        public var indexedVectorDimMin: Int64?
        public var scriptCount: Int64?
        public var vectorIndexTypeCount: [String: Int64]?
        public var vectorSimilarityTypeCount: [String: Int64]?
        public var vectorElementTypeCount: [String: Int64]?

        public init(
            name: String,
            count: Int64,
            indexCount: Int64,
            indexedVectorCount: Int64? = nil,
            indexedVectorDimMax: Int64? = nil,
            indexedVectorDimMin: Int64? = nil,
            scriptCount: Int64? = nil,
            vectorIndexTypeCount: [String: Int64]? = nil,
            vectorSimilarityTypeCount: [String: Int64]? = nil,
            vectorElementTypeCount: [String: Int64]? = nil
        ) {
            self.name = name
            self.count = count
            self.indexCount = indexCount
            self.indexedVectorCount = indexedVectorCount
            self.indexedVectorDimMax = indexedVectorDimMax
            self.indexedVectorDimMin = indexedVectorDimMin
            self.scriptCount = scriptCount
            self.vectorIndexTypeCount = vectorIndexTypeCount
            self.vectorSimilarityTypeCount = vectorSimilarityTypeCount
            self.vectorElementTypeCount = vectorElementTypeCount
        }
    }
}
