public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts2.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dataset: Dataset.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts2.Query.Dataset.Request.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.Dataset.Reply.GetName
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts2.Query.Dataset.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts2.Query.Dataset.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                name: String,
                _ query: ElasticElasticsearchContracts2.Query.Dataset.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(_ query: ElasticElasticsearchContracts2.Query.Dataset.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.Dataset.Reply.GetQuery
        }
    }
}

extension ElasticElasticsearchContracts2.Query.Dataset: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Query.Dataset.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_query/dataset"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts2.Query.Dataset.Request.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Query.Dataset.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_query/dataset"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts2.Query.Dataset.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Query.Dataset.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts2.Query.Dataset.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_query/dataset"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts2.Query.Dataset.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Query.Dataset.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_query/dataset"
        HTTP.Query.form(ElasticElasticsearchContracts2.Query.Dataset.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Query.Dataset {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Query.Dataset.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Query.Dataset.Request {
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

extension ElasticElasticsearchContracts2.Query.Dataset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var dataSource: String
        public var resource: String
        public var description: String?
        public var mappings: Elastic.Elasticsearch.EsqlDatasetMapping?
        public var settings: [String: JSON]?

        public init(dataSource: String, resource: String, description: String? = nil, mappings: Elastic.Elasticsearch.EsqlDatasetMapping? = nil, settings: [String: JSON]? = nil) {
            self.dataSource = dataSource
            self.resource = resource
            self.description = description
            self.mappings = mappings
            self.settings = settings
        }
    }
}

extension ElasticElasticsearchContracts2.Query.Dataset.Request {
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

extension ElasticElasticsearchContracts2.Query.Dataset.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Query.Dataset {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Query.Dataset.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetName: Hashable, Sendable, JSON.Coded {
        public var datasets: [Elastic.Elasticsearch.EsqlESQLDataset]

        public init(datasets: [Elastic.Elasticsearch.EsqlESQLDataset]) {
            self.datasets = datasets
        }
    }
}

extension ElasticElasticsearchContracts2.Query.Dataset.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var datasets: [Elastic.Elasticsearch.EsqlESQLDataset]

        public init(datasets: [Elastic.Elasticsearch.EsqlESQLDataset]) {
            self.datasets = datasets
        }
    }
}
