public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesRecoveryFileDetails: Hashable, Sendable, JSON.Coded {
        public var length: Int64
        public var name: String
        public var recovered: Int64

        public init(length: Int64, name: String, recovered: Int64) {
            self.length = length
            self.name = name
            self.recovered = recovered
        }
    }
}
