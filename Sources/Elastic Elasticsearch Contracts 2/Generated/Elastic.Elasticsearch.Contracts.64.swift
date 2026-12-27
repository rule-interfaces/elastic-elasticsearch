public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2.Ilm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Ilm.Status.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm.Status: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Ilm.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ilm/status"
    }
}

extension ElasticElasticsearchContracts2.Ilm.Status {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Ilm.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var operationMode: ElasticElasticsearchContracts2.Ilm.Status.Reply.Get.OperationMode

        public init(operationMode: ElasticElasticsearchContracts2.Ilm.Status.Reply.Get.OperationMode) {
            self.operationMode = operationMode
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm.Status.Reply.Get.OperationMode {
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

extension ElasticElasticsearchContracts2.Ilm.Status.Reply.Get {
    public enum OperationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case stopping
        case stopped
        case other(String)
    }
}
