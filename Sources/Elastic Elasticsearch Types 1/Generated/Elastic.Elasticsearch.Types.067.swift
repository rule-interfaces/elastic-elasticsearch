import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesAnalyzeAnalyzeToken: Hashable, Sendable, JSON.Coded {
        public var endOffset: Int64
        public var position: Int64
        public var startOffset: Int64
        public var token: String
        public var type: String
        @Named("positionLength")
        public var positionLength: Int64?

        public init(endOffset: Int64, position: Int64, startOffset: Int64, token: String, type: String, positionLength: Int64? = nil) {
            self.endOffset = endOffset
            self.position = position
            self.startOffset = startOffset
            self.token = token
            self.type = type
            self.positionLength = positionLength
        }
    }
}
