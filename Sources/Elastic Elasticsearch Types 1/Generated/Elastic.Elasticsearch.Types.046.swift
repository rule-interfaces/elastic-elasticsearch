public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatThreadPoolThreadPoolRecord: Hashable, Sendable, JSON.Coded {
        public var nodeName: String?
        public var nodeId: String?
        public var ephemeralNodeId: String?
        public var pid: String?
        public var host: String?
        public var ip: String?
        public var port: String?
        public var name: String?
        public var type: String?
        public var active: String?
        public var poolSize: String?
        public var queue: String?
        public var queueSize: String?
        public var rejected: String?
        public var largest: String?
        public var completed: String?
        public var core: Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord.Core?
        public var max: Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord.Max?
        public var size: Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord.Size?
        public var keepAlive: Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord.KeepAlive?

        public init(
            nodeName: String? = nil,
            nodeId: String? = nil,
            ephemeralNodeId: String? = nil,
            pid: String? = nil,
            host: String? = nil,
            ip: String? = nil,
            port: String? = nil,
            name: String? = nil,
            type: String? = nil,
            active: String? = nil,
            poolSize: String? = nil,
            queue: String? = nil,
            queueSize: String? = nil,
            rejected: String? = nil,
            largest: String? = nil,
            completed: String? = nil,
            core: Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord.Core? = nil,
            max: Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord.Max? = nil,
            size: Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord.Size? = nil,
            keepAlive: Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord.KeepAlive? = nil
        ) {
            self.nodeName = nodeName
            self.nodeId = nodeId
            self.ephemeralNodeId = ephemeralNodeId
            self.pid = pid
            self.host = host
            self.ip = ip
            self.port = port
            self.name = name
            self.type = type
            self.active = active
            self.poolSize = poolSize
            self.queue = queue
            self.queueSize = queueSize
            self.rejected = rejected
            self.largest = largest
            self.completed = completed
            self.core = core
            self.max = max
            self.size = size
            self.keepAlive = keepAlive
        }
    }
}

extension Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord.Core {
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

extension Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord.Max {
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

extension Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord.Size {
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

extension Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord.KeepAlive {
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

extension Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord {
    public enum Core: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord {
    public enum Max: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord {
    public enum Size: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord {
    public enum KeepAlive: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}
