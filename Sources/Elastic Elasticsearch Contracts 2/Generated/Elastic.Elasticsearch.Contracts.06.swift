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
    public struct Claim: Claim.Interface, Sendable {
        public protocol Interface {
            func replace(connectorSyncJobId: String, _ request: ElasticElasticsearchContracts2.Connector.SyncJob.Claim.Request.Replace) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Claim: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Claim.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_connector/_sync_job"
        \.connectorSyncJobId
        "_claim"
        HTTP.Body.json(ElasticElasticsearchContracts2.Connector.SyncJob.Claim.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Claim {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Claim.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var workerHostname: String
        public var syncCursor: JSON?

        public init(workerHostname: String, syncCursor: JSON? = nil) {
            self.workerHostname = workerHostname
            self.syncCursor = syncCursor
        }
    }
}
