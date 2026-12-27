public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2.Connector.SyncJob {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func replace(connectorSyncJobId: String, _ request: ElasticElasticsearchContracts2.Connector.SyncJob.Stats.Request.Replace) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Stats.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_connector/_sync_job"
        \.connectorSyncJobId
        "_stats"
        HTTP.Body.json(ElasticElasticsearchContracts2.Connector.SyncJob.Stats.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Stats.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var deletedDocumentCount: Int64
        public var indexedDocumentCount: Int64
        public var indexedDocumentVolume: Int64
        public var lastSeen: Elastic.Elasticsearch.Duration?
        public var metadata: [String: JSON]?
        public var totalDocumentCount: Int64?

        public init(
            deletedDocumentCount: Int64,
            indexedDocumentCount: Int64,
            indexedDocumentVolume: Int64,
            lastSeen: Elastic.Elasticsearch.Duration? = nil,
            metadata: [String: JSON]? = nil,
            totalDocumentCount: Int64? = nil
        ) {
            self.deletedDocumentCount = deletedDocumentCount
            self.indexedDocumentCount = indexedDocumentCount
            self.indexedDocumentVolume = indexedDocumentVolume
            self.lastSeen = lastSeen
            self.metadata = metadata
            self.totalDocumentCount = totalDocumentCount
        }
    }
}
