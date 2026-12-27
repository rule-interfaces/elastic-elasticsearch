public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStatsShardRouting: Hashable, Sendable, JSON.Coded {
        public var node: String
        public var primary: Bool
        public var state: Elastic.Elasticsearch.IndicesStatsShardRouting.State
        public var relocatingNode: Elastic.Elasticsearch.IndicesStatsShardRouting.RelocatingNode?

        public init(node: String, primary: Bool, state: Elastic.Elasticsearch.IndicesStatsShardRouting.State, relocatingNode: Elastic.Elasticsearch.IndicesStatsShardRouting.RelocatingNode? = nil) {
            self.node = node
            self.primary = primary
            self.state = state
            self.relocatingNode = relocatingNode
        }
    }
}

extension Elastic.Elasticsearch.IndicesStatsShardRouting.RelocatingNode {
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

extension Elastic.Elasticsearch.IndicesStatsShardRouting.State {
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

extension Elastic.Elasticsearch.IndicesStatsShardRouting {
    public enum RelocatingNode: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.IndicesStatsShardRouting {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unassigned
        case initializing
        case started
        case relocating
        case other(String)
    }
}
