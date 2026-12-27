public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts4.Ingest.Geoip {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Geoip.Stats.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Geoip.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Ingest.Geoip.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ingest/geoip/stats"
    }
}

extension ElasticElasticsearchContracts4.Ingest.Geoip.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.Ingest.Geoip.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var stats: Elastic.Elasticsearch.IngestGeoIpStatsGeoIpDownloadStatistics
        public var nodes: [String: Elastic.Elasticsearch.IngestGeoIpStatsGeoIpNodeDatabases]

        public init(stats: Elastic.Elasticsearch.IngestGeoIpStatsGeoIpDownloadStatistics, nodes: [String: Elastic.Elasticsearch.IngestGeoIpStatsGeoIpNodeDatabases]) {
            self.stats = stats
            self.nodes = nodes
        }
    }
}
