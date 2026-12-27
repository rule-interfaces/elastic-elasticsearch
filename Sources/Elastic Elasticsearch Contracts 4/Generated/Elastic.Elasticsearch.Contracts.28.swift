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
    public struct StartTrial: StartTrial.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts4.License.StartTrial.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.StartTrial.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts4.License.StartTrial: HTTP.Interface {}

extension ElasticElasticsearchContracts4.License.StartTrial.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_license/start_trial"
        HTTP.Query.form(ElasticElasticsearchContracts4.License.StartTrial.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts4.License.StartTrial {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts4.License.StartTrial.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var acknowledge: Bool?
        public var type: String?
        public var masterTimeout: String?

        public init(acknowledge: Bool? = nil, type: String? = nil, masterTimeout: String? = nil) {
            self.acknowledge = acknowledge
            self.type = type
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts4.License.StartTrial {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.License.StartTrial.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var trialWasStarted: Bool
        public var errorMessage: String?
        public var type: ElasticElasticsearchContracts4.License.StartTrial.Reply.CallAsFunction.TypeValue?

        public init(acknowledged: Bool, trialWasStarted: Bool, errorMessage: String? = nil, type: ElasticElasticsearchContracts4.License.StartTrial.Reply.CallAsFunction.TypeValue? = nil) {
            self.acknowledged = acknowledged
            self.trialWasStarted = trialWasStarted
            self.errorMessage = errorMessage
            self.type = type
        }
    }
}

extension ElasticElasticsearchContracts4.License.StartTrial.Reply.CallAsFunction.TypeValue {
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

extension ElasticElasticsearchContracts4.License.StartTrial.Reply.CallAsFunction {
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
