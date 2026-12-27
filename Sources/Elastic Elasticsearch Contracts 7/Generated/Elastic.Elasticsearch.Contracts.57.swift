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

extension ElasticElasticsearchContracts7.Slm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts7.Slm.Status.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Slm.Status.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Slm.Status: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Slm.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_slm/status"
        HTTP.Query.form(ElasticElasticsearchContracts7.Slm.Status.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Slm.Status {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Slm.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts7.Slm.Status {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Slm.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var operationMode: ElasticElasticsearchContracts7.Slm.Status.Reply.Get.OperationMode

        public init(operationMode: ElasticElasticsearchContracts7.Slm.Status.Reply.Get.OperationMode) {
            self.operationMode = operationMode
        }
    }
}

extension ElasticElasticsearchContracts7.Slm.Status.Reply.Get.OperationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUNNING": .running
            case "STOPPING": .stopping
            case "STOPPED": .stopped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "RUNNING"
        case .stopping: "STOPPING"
        case .stopped: "STOPPED"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts7.Slm.Status.Reply.Get {
    public enum OperationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case stopping
        case stopped
        case other(String)
    }
}
