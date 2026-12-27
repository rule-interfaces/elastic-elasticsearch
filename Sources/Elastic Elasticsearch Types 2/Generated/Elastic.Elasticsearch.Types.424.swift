public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesIoStatDevice: Hashable, Sendable, JSON.Coded {
        public var deviceName: String?
        public var operations: Int64?
        public var readKilobytes: Int64?
        public var readOperations: Int64?
        public var writeKilobytes: Int64?
        public var writeOperations: Int64?

        public init(deviceName: String? = nil, operations: Int64? = nil, readKilobytes: Int64? = nil, readOperations: Int64? = nil, writeKilobytes: Int64? = nil, writeOperations: Int64? = nil) {
            self.deviceName = deviceName
            self.operations = operations
            self.readKilobytes = readKilobytes
            self.readOperations = readOperations
            self.writeKilobytes = writeKilobytes
            self.writeOperations = writeOperations
        }
    }
}
