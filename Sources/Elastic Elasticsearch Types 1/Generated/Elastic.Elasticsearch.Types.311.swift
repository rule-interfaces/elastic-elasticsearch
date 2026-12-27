import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesAnalyzeExplainAnalyzeToken: Hashable, Sendable, JSON.Coded {
        public var bytes: String
        public var endOffset: Int64
        public var position: Int64
        @Named("positionLength")
        public var positionLength: Int64
        public var startOffset: Int64
        @Named("termFrequency")
        public var termFrequency: Int64
        public var token: String
        public var type: String
        public var keyword: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            bytes: String,
            endOffset: Int64,
            position: Int64,
            positionLength: Int64,
            startOffset: Int64,
            termFrequency: Int64,
            token: String,
            type: String,
            keyword: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.bytes = bytes
            self.endOffset = endOffset
            self.position = position
            self.positionLength = positionLength
            self.startOffset = startOffset
            self.termFrequency = termFrequency
            self.token = token
            self.type = type
            self.keyword = keyword
            self.additional = additional
        }
    }
}
