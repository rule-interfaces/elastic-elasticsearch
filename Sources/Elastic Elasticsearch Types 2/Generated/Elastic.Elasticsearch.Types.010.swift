import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatAllocationAllocationRecord: Hashable, Sendable, JSON.Coded {
        public var shards: String?
        @Named("shards.undesired")
        public var shardsUndesired: Elastic.Elasticsearch.CatAllocationAllocationRecord.ShardsUndesired?
        @Named("write_load.forecast")
        public var writeLoadForecast: Elastic.Elasticsearch.CatAllocationAllocationRecord.WriteLoadForecast?
        @Named("disk.indices.forecast")
        public var diskIndicesForecast: Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskIndicesForecast?
        @Named("disk.indices")
        public var diskIndices: Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskIndices?
        @Named("disk.used")
        public var diskUsed: Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskUsed?
        @Named("disk.avail")
        public var diskAvail: Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskAvail?
        @Named("disk.total")
        public var diskTotal: Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskTotal?
        @Named("disk.percent")
        public var diskPercent: Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskPercent?
        public var host: Elastic.Elasticsearch.CatAllocationAllocationRecord.Host?
        public var ip: Elastic.Elasticsearch.CatAllocationAllocationRecord.Ip?
        public var node: String?
        @Named("node.role")
        public var nodeRole: Elastic.Elasticsearch.CatAllocationAllocationRecord.NodeRole?

        public init(
            shards: String? = nil,
            shardsUndesired: Elastic.Elasticsearch.CatAllocationAllocationRecord.ShardsUndesired? = nil,
            writeLoadForecast: Elastic.Elasticsearch.CatAllocationAllocationRecord.WriteLoadForecast? = nil,
            diskIndicesForecast: Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskIndicesForecast? = nil,
            diskIndices: Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskIndices? = nil,
            diskUsed: Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskUsed? = nil,
            diskAvail: Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskAvail? = nil,
            diskTotal: Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskTotal? = nil,
            diskPercent: Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskPercent? = nil,
            host: Elastic.Elasticsearch.CatAllocationAllocationRecord.Host? = nil,
            ip: Elastic.Elasticsearch.CatAllocationAllocationRecord.Ip? = nil,
            node: String? = nil,
            nodeRole: Elastic.Elasticsearch.CatAllocationAllocationRecord.NodeRole? = nil
        ) {
            self.shards = shards
            self.shardsUndesired = shardsUndesired
            self.writeLoadForecast = writeLoadForecast
            self.diskIndicesForecast = diskIndicesForecast
            self.diskIndices = diskIndices
            self.diskUsed = diskUsed
            self.diskAvail = diskAvail
            self.diskTotal = diskTotal
            self.diskPercent = diskPercent
            self.host = host
            self.ip = ip
            self.node = node
            self.nodeRole = nodeRole
        }
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord.ShardsUndesired {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord.WriteLoadForecast {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber || json.isString { return .any(try Elastic.Elasticsearch.Stringifieddouble.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.Stringifieddouble.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskIndicesForecast {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber || json.isString { return .any(try Elastic.Elasticsearch.ByteSize.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.ByteSize.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskIndices {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber || json.isString { return .any(try Elastic.Elasticsearch.ByteSize.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.ByteSize.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskUsed {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber || json.isString { return .any(try Elastic.Elasticsearch.ByteSize.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.ByteSize.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskAvail {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber || json.isString { return .any(try Elastic.Elasticsearch.ByteSize.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.ByteSize.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskTotal {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber || json.isString { return .any(try Elastic.Elasticsearch.ByteSize.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.ByteSize.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord.DiskPercent {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isNumber { return .any(try Elastic.Elasticsearch.Percentage.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.Percentage.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord.Host {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .typesHost(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typesHost(let value): try String.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord.Ip {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .typesIp(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typesIp(let value): try String.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord.NodeRole {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord {
    public enum ShardsUndesired: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord {
    public enum WriteLoadForecast: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.Stringifieddouble)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord {
    public enum DiskIndicesForecast: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.ByteSize)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord {
    public enum DiskIndices: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.ByteSize)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord {
    public enum DiskUsed: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.ByteSize)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord {
    public enum DiskAvail: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.ByteSize)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord {
    public enum DiskTotal: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.ByteSize)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord {
    public enum DiskPercent: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.Percentage)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord {
    public enum Host: Hashable, Sendable, JSON.Coded {
        indirect case typesHost(String)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord {
    public enum Ip: Hashable, Sendable, JSON.Coded {
        indirect case typesIp(String)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatAllocationAllocationRecord {
    public enum NodeRole: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}
