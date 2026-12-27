public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcrReadException: Hashable, Sendable, JSON.Coded {
        public var exception: Elastic.Elasticsearch.ErrorCause
        public var fromSeqNo: Int64
        public var retries: Int64

        public init(exception: Elastic.Elasticsearch.ErrorCause, fromSeqNo: Int64, retries: Int64) {
            self.exception = exception
            self.fromSeqNo = fromSeqNo
            self.retries = retries
        }
    }
}
