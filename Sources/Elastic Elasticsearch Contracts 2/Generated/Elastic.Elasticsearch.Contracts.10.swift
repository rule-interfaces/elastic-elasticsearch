public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2.Connector.Filtering {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(connectorId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Filtering.Activate.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Filtering.Activate: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Connector.Filtering.Activate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_connector"
        \.connectorId
        "_filtering/_activate"
    }
}

extension ElasticElasticsearchContracts2.Connector.Filtering.Activate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Connector.Filtering.Activate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var result: ElasticElasticsearchContracts2.Connector.Filtering.Activate.Reply.CallAsFunction.Result

        public init(result: ElasticElasticsearchContracts2.Connector.Filtering.Activate.Reply.CallAsFunction.Result) {
            self.result = result
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Filtering.Activate.Reply.CallAsFunction.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "updated": .updated
            case "deleted": .deleted
            case "not_found": .notFound
            case "noop": .noop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .updated: "updated"
        case .deleted: "deleted"
        case .notFound: "not_found"
        case .noop: "noop"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Filtering.Activate.Reply.CallAsFunction {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}
