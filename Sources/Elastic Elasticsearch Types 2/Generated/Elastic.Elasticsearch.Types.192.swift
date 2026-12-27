import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityUserProfileHitMetadata: Hashable, Sendable, JSON.Coded {
        @Named("_primary_term")
        public var primaryTerm: Int64
        @Named("_seq_no")
        public var seqNo: Int64

        public init(primaryTerm: Int64, seqNo: Int64) {
            self.primaryTerm = primaryTerm
            self.seqNo = seqNo
        }
    }
}
