public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeJvmInfo: Hashable, Sendable, JSON.Coded {
        public var gcCollectors: [String]
        public var mem: Elastic.Elasticsearch.NodesInfoNodeInfoJvmMemory
        public var memoryPools: [String]
        public var pid: Int64
        public var startTimeInMillis: Int64
        public var version: String
        public var vmName: String
        public var vmVendor: String
        public var vmVersion: String
        public var usingBundledJdk: Bool
        public var inputArguments: [String]
        public var usingCompressedOrdinaryObjectPointers: Elastic.Elasticsearch.NodesInfoNodeJvmInfo.UsingCompressedOrdinaryObjectPointers?

        public init(
            gcCollectors: [String],
            mem: Elastic.Elasticsearch.NodesInfoNodeInfoJvmMemory,
            memoryPools: [String],
            pid: Int64,
            startTimeInMillis: Int64,
            version: String,
            vmName: String,
            vmVendor: String,
            vmVersion: String,
            usingBundledJdk: Bool,
            inputArguments: [String],
            usingCompressedOrdinaryObjectPointers: Elastic.Elasticsearch.NodesInfoNodeJvmInfo.UsingCompressedOrdinaryObjectPointers? = nil
        ) {
            self.gcCollectors = gcCollectors
            self.mem = mem
            self.memoryPools = memoryPools
            self.pid = pid
            self.startTimeInMillis = startTimeInMillis
            self.version = version
            self.vmName = vmName
            self.vmVendor = vmVendor
            self.vmVersion = vmVersion
            self.usingBundledJdk = usingBundledJdk
            self.inputArguments = inputArguments
            self.usingCompressedOrdinaryObjectPointers = usingCompressedOrdinaryObjectPointers
        }
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeJvmInfo.UsingCompressedOrdinaryObjectPointers {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeJvmInfo {
    public enum UsingCompressedOrdinaryObjectPointers: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}
