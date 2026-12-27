public import Elastic_Elasticsearch_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts4.License {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StartBasic: StartBasic.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts4.License.StartBasic.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.StartBasic.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts4.License.StartBasic: HTTP.Interface {}

extension ElasticElasticsearchContracts4.License.StartBasic.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_license/start_basic"
        HTTP.Query.form(ElasticElasticsearchContracts4.License.StartBasic.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts4.License.StartBasic {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts4.License.StartBasic.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var acknowledge: Bool?
        public var masterTimeout: String?
        public var timeout: String?

        public init(acknowledge: Bool? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.acknowledge = acknowledge
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.License.StartBasic {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.License.StartBasic.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var basicWasStarted: Bool
        public var errorMessage: String?
        public var type: ElasticElasticsearchContracts4.License.StartBasic.Reply.CallAsFunction.TypeValue?
        public var acknowledge: [String: ElasticElasticsearchContracts4.License.StartBasic.Reply.CallAsFunction.Acknowledge]?

        public init(
            acknowledged: Bool,
            basicWasStarted: Bool,
            errorMessage: String? = nil,
            type: ElasticElasticsearchContracts4.License.StartBasic.Reply.CallAsFunction.TypeValue? = nil,
            acknowledge: [String: ElasticElasticsearchContracts4.License.StartBasic.Reply.CallAsFunction.Acknowledge]? = nil
        ) {
            self.acknowledged = acknowledged
            self.basicWasStarted = basicWasStarted
            self.errorMessage = errorMessage
            self.type = type
            self.acknowledge = acknowledge
        }
    }
}

extension ElasticElasticsearchContracts4.License.StartBasic.Reply.CallAsFunction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "missing": .missing
            case "trial": .trial
            case "basic": .basic
            case "standard": .standard
            case "dev": .dev
            case "silver": .silver
            case "gold": .gold
            case "platinum": .platinum
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .missing: "missing"
        case .trial: "trial"
        case .basic: "basic"
        case .standard: "standard"
        case .dev: "dev"
        case .silver: "silver"
        case .gold: "gold"
        case .platinum: "platinum"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts4.License.StartBasic.Reply.CallAsFunction.Acknowledge {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts4.License.StartBasic.Reply.CallAsFunction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case missing
        case trial
        case basic
        case standard
        case dev
        case silver
        case gold
        case platinum
        case enterprise
        case other(String)
    }
}

extension ElasticElasticsearchContracts4.License.StartBasic.Reply.CallAsFunction {
    public enum Acknowledge: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
