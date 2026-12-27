public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesModifyDataStreamIndexAndDataStreamAction: Hashable, Sendable, JSON.Coded {
        public var dataStream: String
        public var index: String

        public init(dataStream: String, index: String) {
            self.dataStream = dataStream
            self.index = index
        }
    }
}
