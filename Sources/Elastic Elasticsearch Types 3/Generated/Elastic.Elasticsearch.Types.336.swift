public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoHttp: Hashable, Sendable, JSON.Coded {
        public var boundAddress: [String]
        public var maxContentLengthInBytes: Int64
        public var publishAddress: String
        public var maxContentLength: Elastic.Elasticsearch.ByteSize?

        public init(boundAddress: [String], maxContentLengthInBytes: Int64, publishAddress: String, maxContentLength: Elastic.Elasticsearch.ByteSize? = nil) {
            self.boundAddress = boundAddress
            self.maxContentLengthInBytes = maxContentLengthInBytes
            self.publishAddress = publishAddress
            self.maxContentLength = maxContentLength
        }
    }
}
