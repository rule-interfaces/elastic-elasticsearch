public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeShard: Hashable, Sendable, JSON.Coded {
        public var state: Elastic.Elasticsearch.NodeShard.State
        public var primary: Bool
        public var shard: Int64
        public var index: String
        public var node: String?
        public var allocationId: [String: String]?
        public var recoverySource: [String: String]?
        public var unassignedInfo: Elastic.Elasticsearch.ClusterAllocationExplainUnassignedInformation?
        public var relocatingNode: Elastic.Elasticsearch.NodeShard.RelocatingNode?
        public var relocationFailureInfo: Elastic.Elasticsearch.RelocationFailureInfo?

        public init(
            state: Elastic.Elasticsearch.NodeShard.State,
            primary: Bool,
            shard: Int64,
            index: String,
            node: String? = nil,
            allocationId: [String: String]? = nil,
            recoverySource: [String: String]? = nil,
            unassignedInfo: Elastic.Elasticsearch.ClusterAllocationExplainUnassignedInformation? = nil,
            relocatingNode: Elastic.Elasticsearch.NodeShard.RelocatingNode? = nil,
            relocationFailureInfo: Elastic.Elasticsearch.RelocationFailureInfo? = nil
        ) {
            self.state = state
            self.primary = primary
            self.shard = shard
            self.index = index
            self.node = node
            self.allocationId = allocationId
            self.recoverySource = recoverySource
            self.unassignedInfo = unassignedInfo
            self.relocatingNode = relocatingNode
            self.relocationFailureInfo = relocationFailureInfo
        }
    }
}

extension Elastic.Elasticsearch.NodeShard.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNASSIGNED": .unassigned
            case "INITIALIZING": .initializing
            case "STARTED": .started
            case "RELOCATING": .relocating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unassigned: "UNASSIGNED"
        case .initializing: "INITIALIZING"
        case .started: "STARTED"
        case .relocating: "RELOCATING"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.NodeShard.RelocatingNode {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .typesNodeId(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typesNodeId(let value): try String.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.NodeShard {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unassigned
        case initializing
        case started
        case relocating
        case other(String)
    }
}

extension Elastic.Elasticsearch.NodeShard {
    public enum RelocatingNode: Hashable, Sendable, JSON.Coded {
        indirect case typesNodeId(String)
        indirect case text(String)
        case other(JSON)
    }
}
