public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageVector: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var denseVectorDimsAvgCount: Int64
        public var denseVectorFieldsCount: Int64
        public var sparseVectorFieldsCount: Int64?

        public init(available: Bool, enabled: Bool, denseVectorDimsAvgCount: Int64, denseVectorFieldsCount: Int64, sparseVectorFieldsCount: Int64? = nil) {
            self.available = available
            self.enabled = enabled
            self.denseVectorDimsAvgCount = denseVectorDimsAvgCount
            self.denseVectorFieldsCount = denseVectorFieldsCount
            self.sparseVectorFieldsCount = sparseVectorFieldsCount
        }
    }
}
