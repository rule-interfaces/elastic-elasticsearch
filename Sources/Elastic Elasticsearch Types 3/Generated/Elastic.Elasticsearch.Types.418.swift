public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesPressureMemory: Hashable, Sendable, JSON.Coded {
        public var all: Elastic.Elasticsearch.ByteSize?
        public var allInBytes: Int64?
        public var combinedCoordinatingAndPrimary: Elastic.Elasticsearch.ByteSize?
        public var combinedCoordinatingAndPrimaryInBytes: Int64?
        public var coordinating: Elastic.Elasticsearch.ByteSize?
        public var coordinatingInBytes: Int64?
        public var primary: Elastic.Elasticsearch.ByteSize?
        public var primaryInBytes: Int64?
        public var replica: Elastic.Elasticsearch.ByteSize?
        public var replicaInBytes: Int64?
        public var coordinatingRejections: Int64?
        public var primaryRejections: Int64?
        public var replicaRejections: Int64?
        public var primaryDocumentRejections: Int64?
        public var largeOperationRejections: Int64?

        public init(
            all: Elastic.Elasticsearch.ByteSize? = nil,
            allInBytes: Int64? = nil,
            combinedCoordinatingAndPrimary: Elastic.Elasticsearch.ByteSize? = nil,
            combinedCoordinatingAndPrimaryInBytes: Int64? = nil,
            coordinating: Elastic.Elasticsearch.ByteSize? = nil,
            coordinatingInBytes: Int64? = nil,
            primary: Elastic.Elasticsearch.ByteSize? = nil,
            primaryInBytes: Int64? = nil,
            replica: Elastic.Elasticsearch.ByteSize? = nil,
            replicaInBytes: Int64? = nil,
            coordinatingRejections: Int64? = nil,
            primaryRejections: Int64? = nil,
            replicaRejections: Int64? = nil,
            primaryDocumentRejections: Int64? = nil,
            largeOperationRejections: Int64? = nil
        ) {
            self.all = all
            self.allInBytes = allInBytes
            self.combinedCoordinatingAndPrimary = combinedCoordinatingAndPrimary
            self.combinedCoordinatingAndPrimaryInBytes = combinedCoordinatingAndPrimaryInBytes
            self.coordinating = coordinating
            self.coordinatingInBytes = coordinatingInBytes
            self.primary = primary
            self.primaryInBytes = primaryInBytes
            self.replica = replica
            self.replicaInBytes = replicaInBytes
            self.coordinatingRejections = coordinatingRejections
            self.primaryRejections = primaryRejections
            self.replicaRejections = replicaRejections
            self.primaryDocumentRejections = primaryDocumentRejections
            self.largeOperationRejections = largeOperationRejections
        }
    }
}
