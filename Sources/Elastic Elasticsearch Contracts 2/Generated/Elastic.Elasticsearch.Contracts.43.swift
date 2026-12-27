public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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

extension ElasticElasticsearchContracts2.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataSource: DataSource.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts2.Query.DataSource.Request.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.DataSource.Reply.GetName
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts2.Query.DataSource.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts2.Query.DataSource.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                name: String,
                _ query: ElasticElasticsearchContracts2.Query.DataSource.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(
                _ query: ElasticElasticsearchContracts2.Query.DataSource.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.DataSource.Reply.GetQuery
        }
    }
}

extension ElasticElasticsearchContracts2.Query.DataSource: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Query.DataSource.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_query/data_source"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts2.Query.DataSource.Request.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Query.DataSource.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_query/data_source"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts2.Query.DataSource.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Query.DataSource.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts2.Query.DataSource.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_query/data_source"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts2.Query.DataSource.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Query.DataSource.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_query/data_source"
        HTTP.Query.form(ElasticElasticsearchContracts2.Query.DataSource.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Query.DataSource {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Query.DataSource.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Query.DataSource.Request {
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

extension ElasticElasticsearchContracts2.Query.DataSource.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var description: String?
        public var settings: [String: JSON]?

        public init(type: String, description: String? = nil, settings: [String: JSON]? = nil) {
            self.type = type
            self.description = description
            self.settings = settings
        }
    }
}

extension ElasticElasticsearchContracts2.Query.DataSource.Request {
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

extension ElasticElasticsearchContracts2.Query.DataSource.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Query.DataSource {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Query.DataSource.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetName: Hashable, Sendable, JSON.Coded {
        public var dataSources: [Elastic.Elasticsearch.EsqlESQLDataSource]

        public init(dataSources: [Elastic.Elasticsearch.EsqlESQLDataSource]) {
            self.dataSources = dataSources
        }
    }
}

extension ElasticElasticsearchContracts2.Query.DataSource.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var dataSources: [Elastic.Elasticsearch.EsqlESQLDataSource]

        public init(dataSources: [Elastic.Elasticsearch.EsqlESQLDataSource]) {
            self.dataSources = dataSources
        }
    }
}
