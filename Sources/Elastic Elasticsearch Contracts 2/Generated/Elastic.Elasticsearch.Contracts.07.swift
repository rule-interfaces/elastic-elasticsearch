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
    public struct Error: ElasticElasticsearchContracts2.Connector.SyncJob.Error.Interface, Sendable {
        public protocol Interface {
            func replace(connectorSyncJobId: String, _ request: ElasticElasticsearchContracts2.Connector.SyncJob.Error.Request.Replace) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Error: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Error.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_connector/_sync_job"
        \.connectorSyncJobId
        "_error"
        HTTP.Body.json(ElasticElasticsearchContracts2.Connector.SyncJob.Error.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Error {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Error.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var error: String

        public init(error: String) {
            self.error = error
        }
    }
}
