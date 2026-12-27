public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmForceMergeAction: Hashable, Sendable, JSON.Coded {
        public var maxNumSegments: Int64
        public var indexCodec: String?

        public init(maxNumSegments: Int64, indexCodec: String? = nil) {
            self.maxNumSegments = maxNumSegments
            self.indexCodec = indexCodec
        }
    }
}
