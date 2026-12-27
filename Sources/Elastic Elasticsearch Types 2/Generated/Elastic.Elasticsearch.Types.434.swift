public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum NodesInfoNodeInfoSettingsTransportType: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.NodesInfoNodeInfoSettingsTransportType.Full)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeInfoSettingsTransportType {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["default"]) { return .full(try Elastic.Elasticsearch.NodesInfoNodeInfoSettingsTransportType.Full.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.NodesInfoNodeInfoSettingsTransportType.Full.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeInfoSettingsTransportType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var `default`: String

        public init(default: String) {
            self.`default` = `default`
        }
    }
}
