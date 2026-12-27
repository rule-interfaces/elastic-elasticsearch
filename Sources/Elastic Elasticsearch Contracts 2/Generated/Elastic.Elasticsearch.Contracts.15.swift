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
    public struct Error: ElasticElasticsearchContracts2.Connector.Error.Interface, Sendable {
        public protocol Interface {
            func replace(
                connectorId: String,
                _ request: ElasticElasticsearchContracts2.Connector.Error.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Error.Reply.Replace
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Error: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Connector.Error.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_connector"
        \.connectorId
        "_error"
        HTTP.Body.json(ElasticElasticsearchContracts2.Connector.Error.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.Error {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Connector.Error.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var error: ElasticElasticsearchContracts2.Connector.Error.Request.Replace.Error

        public init(error: ElasticElasticsearchContracts2.Connector.Error.Request.Replace.Error) {
            self.error = error
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Error {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Connector.Error.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var result: ElasticElasticsearchContracts2.Connector.Error.Reply.Replace.Result

        public init(result: ElasticElasticsearchContracts2.Connector.Error.Reply.Replace.Result) {
            self.result = result
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Error.Request.Replace.Error {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .specUtilsNullValue(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .specUtilsNullValue(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts2.Connector.Error.Request.Replace {
    public enum Error: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case specUtilsNullValue(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts2.Connector.Error.Reply.Replace.Result {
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

extension ElasticElasticsearchContracts2.Connector.Error.Reply.Replace {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}
