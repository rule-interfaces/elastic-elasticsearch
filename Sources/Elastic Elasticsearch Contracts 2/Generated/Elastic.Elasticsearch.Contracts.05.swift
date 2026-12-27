public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElasticElasticsearchContracts2.Connector.SyncJob {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CheckIn: CheckIn.Interface, Sendable {
        public protocol Interface {
            func replace(connectorSyncJobId: String) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.CheckIn: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Connector.SyncJob.CheckIn.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_connector/_sync_job"
        \.connectorSyncJobId
        "_check_in"
    }
}
