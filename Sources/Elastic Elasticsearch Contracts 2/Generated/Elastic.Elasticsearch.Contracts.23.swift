public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2.Connector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func replace(
                connectorId: String,
                _ request: ElasticElasticsearchContracts2.Connector.Status.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Status.Reply.Replace
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Status: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Connector.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_connector"
        \.connectorId
        "_status"
        HTTP.Body.json(ElasticElasticsearchContracts2.Connector.Status.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.Status {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Connector.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var status: ElasticElasticsearchContracts2.Connector.Status.Request.Replace.Status

        public init(status: ElasticElasticsearchContracts2.Connector.Status.Request.Replace.Status) {
            self.status = status
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Status {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Connector.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var result: ElasticElasticsearchContracts2.Connector.Status.Reply.Replace.Result

        public init(result: ElasticElasticsearchContracts2.Connector.Status.Reply.Replace.Result) {
            self.result = result
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Status.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "needs_configuration": .needsConfiguration
            case "configured": .configured
            case "connected": .connected
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .needsConfiguration: "needs_configuration"
        case .configured: "configured"
        case .connected: "connected"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Status.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case needsConfiguration
        case configured
        case connected
        case error
        case other(String)
    }
}

extension ElasticElasticsearchContracts2.Connector.Status.Reply.Replace.Result {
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

extension ElasticElasticsearchContracts2.Connector.Status.Reply.Replace {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}
