public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSegmentsSegment: Hashable, Sendable, JSON.Coded {
        public var committed: Bool
        public var deletedDocs: Int64
        public var generation: Int64
        public var search: Bool
        public var sizeInBytes: Double
        public var numDocs: Int64
        public var attributes: [String: String]?
        public var compound: Bool?
        public var mergeId: String?
        public var sort: [Elastic.Elasticsearch.IndicesSegmentsSegmentSort]?
        public var size: Elastic.Elasticsearch.ByteSize?
        public var version: String?
        public var autoCalibration: [String: Elastic.Elasticsearch.IndicesSegmentsOsqSegmentAutoCalibration]?

        public init(
            committed: Bool,
            deletedDocs: Int64,
            generation: Int64,
            search: Bool,
            sizeInBytes: Double,
            numDocs: Int64,
            attributes: [String: String]? = nil,
            compound: Bool? = nil,
            mergeId: String? = nil,
            sort: [Elastic.Elasticsearch.IndicesSegmentsSegmentSort]? = nil,
            size: Elastic.Elasticsearch.ByteSize? = nil,
            version: String? = nil,
            autoCalibration: [String: Elastic.Elasticsearch.IndicesSegmentsOsqSegmentAutoCalibration]? = nil
        ) {
            self.committed = committed
            self.deletedDocs = deletedDocs
            self.generation = generation
            self.search = search
            self.sizeInBytes = sizeInBytes
            self.numDocs = numDocs
            self.attributes = attributes
            self.compound = compound
            self.mergeId = mergeId
            self.sort = sort
            self.size = size
            self.version = version
            self.autoCalibration = autoCalibration
        }
    }
}
