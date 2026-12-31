public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranslogStats: Hashable, Sendable, JSON.Coded {
        public var earliestLastModifiedAge: Int64
        public var operations: Int64
        public var sizeInBytes: Int64
        public var uncommittedOperations: Int64
        public var uncommittedSizeInBytes: Int64
        public var size: String?
        public var uncommittedSize: String?

        public init(
            earliestLastModifiedAge: Int64,
            operations: Int64,
            sizeInBytes: Int64,
            uncommittedOperations: Int64,
            uncommittedSizeInBytes: Int64,
            size: String? = nil,
            uncommittedSize: String? = nil
        ) {
            self.earliestLastModifiedAge = earliestLastModifiedAge
            self.operations = operations
            self.sizeInBytes = sizeInBytes
            self.uncommittedOperations = uncommittedOperations
            self.uncommittedSizeInBytes = uncommittedSizeInBytes
            self.size = size
            self.uncommittedSize = uncommittedSize
        }
    }
}
