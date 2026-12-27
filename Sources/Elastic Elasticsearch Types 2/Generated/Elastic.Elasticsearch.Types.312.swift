public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermvectorsToken: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        public var endOffset: Int64?
        public var payload: String?
        public var startOffset: Int64?

        public init(position: Int64, endOffset: Int64? = nil, payload: String? = nil, startOffset: Int64? = nil) {
            self.position = position
            self.endOffset = endOffset
            self.payload = payload
            self.startOffset = startOffset
        }
    }
}
