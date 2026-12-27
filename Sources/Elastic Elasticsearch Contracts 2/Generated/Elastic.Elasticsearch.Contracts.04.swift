public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2.Connector.SyncJob {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(connectorSyncJobId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.SyncJob.Cancel.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Cancel: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Cancel.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_connector/_sync_job"
        \.connectorSyncJobId
        "_cancel"
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Cancel {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Cancel.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var result: ElasticElasticsearchContracts2.Connector.SyncJob.Cancel.Reply.CallAsFunction.Result

        public init(result: ElasticElasticsearchContracts2.Connector.SyncJob.Cancel.Reply.CallAsFunction.Result) {
            self.result = result
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Cancel.Reply.CallAsFunction.Result {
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

extension ElasticElasticsearchContracts2.Connector.SyncJob.Cancel.Reply.CallAsFunction {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}
