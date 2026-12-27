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
    public struct ApiKeyId: ApiKeyId.Interface, Sendable {
        public protocol Interface {
            func replace(
                connectorId: String,
                _ request: ElasticElasticsearchContracts2.Connector.ApiKeyId.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.ApiKeyId.Reply.Replace
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.ApiKeyId: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Connector.ApiKeyId.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_connector"
        \.connectorId
        "_api_key_id"
        HTTP.Body.json(ElasticElasticsearchContracts2.Connector.ApiKeyId.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.ApiKeyId {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Connector.ApiKeyId.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var apiKeyId: String?
        public var apiKeySecretId: String?

        public init(apiKeyId: String? = nil, apiKeySecretId: String? = nil) {
            self.apiKeyId = apiKeyId
            self.apiKeySecretId = apiKeySecretId
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.ApiKeyId {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Connector.ApiKeyId.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var result: ElasticElasticsearchContracts2.Connector.ApiKeyId.Reply.Replace.Result

        public init(result: ElasticElasticsearchContracts2.Connector.ApiKeyId.Reply.Replace.Result) {
            self.result = result
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.ApiKeyId.Reply.Replace.Result {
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

extension ElasticElasticsearchContracts2.Connector.ApiKeyId.Reply.Replace {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}
