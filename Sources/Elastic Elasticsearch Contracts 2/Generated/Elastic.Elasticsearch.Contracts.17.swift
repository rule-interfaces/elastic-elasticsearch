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
    public struct IndexName: IndexName.Interface, Sendable {
        public protocol Interface {
            func replace(
                connectorId: String,
                _ request: ElasticElasticsearchContracts2.Connector.IndexName.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.IndexName.Reply.Replace
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.IndexName: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Connector.IndexName.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_connector"
        \.connectorId
        "_index_name"
        HTTP.Body.json(ElasticElasticsearchContracts2.Connector.IndexName.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.IndexName {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Connector.IndexName.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var indexName: ElasticElasticsearchContracts2.Connector.IndexName.Request.Replace.IndexName

        public init(indexName: ElasticElasticsearchContracts2.Connector.IndexName.Request.Replace.IndexName) {
            self.indexName = indexName
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.IndexName {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Connector.IndexName.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var result: ElasticElasticsearchContracts2.Connector.IndexName.Reply.Replace.Result

        public init(result: ElasticElasticsearchContracts2.Connector.IndexName.Reply.Replace.Result) {
            self.result = result
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.IndexName.Request.Replace.IndexName {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .typesIndexName(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .specUtilsNullValue(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typesIndexName(let value): try String.coder.json(value)
                case .specUtilsNullValue(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts2.Connector.IndexName.Request.Replace {
    public enum IndexName: Hashable, Sendable, JSON.Coded {
        indirect case typesIndexName(String)
        indirect case specUtilsNullValue(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts2.Connector.IndexName.Reply.Replace.Result {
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

extension ElasticElasticsearchContracts2.Connector.IndexName.Reply.Replace {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}
