import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesRequestCounts: Hashable, Sendable, JSON.Coded {
        @Named("GetBlobProperties")
        public var getBlobProperties: Int64?
        @Named("GetBlob")
        public var getBlob: Int64?
        @Named("ListBlobs")
        public var listBlobs: Int64?
        @Named("PutBlob")
        public var putBlob: Int64?
        @Named("PutBlock")
        public var putBlock: Int64?
        @Named("PutBlockList")
        public var putBlockList: Int64?
        @Named("GetObject")
        public var getObject: Int64?
        @Named("ListObjects")
        public var listObjects: Int64?
        @Named("InsertObject")
        public var insertObject: Int64?
        @Named("PutObject")
        public var putObject: Int64?
        @Named("PutMultipartObject")
        public var putMultipartObject: Int64?

        public init(
            getBlobProperties: Int64? = nil,
            getBlob: Int64? = nil,
            listBlobs: Int64? = nil,
            putBlob: Int64? = nil,
            putBlock: Int64? = nil,
            putBlockList: Int64? = nil,
            getObject: Int64? = nil,
            listObjects: Int64? = nil,
            insertObject: Int64? = nil,
            putObject: Int64? = nil,
            putMultipartObject: Int64? = nil
        ) {
            self.getBlobProperties = getBlobProperties
            self.getBlob = getBlob
            self.listBlobs = listBlobs
            self.putBlob = putBlob
            self.putBlock = putBlock
            self.putBlockList = putBlockList
            self.getObject = getObject
            self.listObjects = listObjects
            self.insertObject = insertObject
            self.putObject = putObject
            self.putMultipartObject = putMultipartObject
        }
    }
}
