public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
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

extension ElasticElasticsearchContracts4.Ingest.IpLocation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Database: Database.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Reply.GetId
            func replace(
                id: String,
                _ query: ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                id: String,
                _ query: ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.IpLocation.Database: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Ingest.IpLocation.Database.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ingest/ip_location/database"
        \.id
    }
}

extension ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ingest/ip_location/database"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ingest/ip_location/database"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ingest/ip_location/database"
    }
}

extension ElasticElasticsearchContracts4.Ingest.IpLocation.Database {
    public enum Request {}
}

extension ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var maxmind: Elastic.Elasticsearch.IngestMaxmind?
        public var ipinfo: JSON?

        public init(name: String, maxmind: Elastic.Elasticsearch.IngestMaxmind? = nil, ipinfo: JSON? = nil) {
            self.name = name
            self.maxmind = maxmind
            self.ipinfo = ipinfo
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.IpLocation.Database {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var databases: [Elastic.Elasticsearch.IngestGetIpLocationDatabaseDatabaseConfigurationMetadata]

        public init(databases: [Elastic.Elasticsearch.IngestGetIpLocationDatabaseDatabaseConfigurationMetadata]) {
            self.databases = databases
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.IpLocation.Database.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var databases: [Elastic.Elasticsearch.IngestGetIpLocationDatabaseDatabaseConfigurationMetadata]

        public init(databases: [Elastic.Elasticsearch.IngestGetIpLocationDatabaseDatabaseConfigurationMetadata]) {
            self.databases = databases
        }
    }
}
