import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts4.Ingest {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pipeline: Pipeline.Interface, Sendable {
        public protocol Interface {
            var simulate: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate { get }
            func get(
                id: String,
                _ query: ElasticElasticsearchContracts4.Ingest.Pipeline.Request.GetIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IngestPipeline]
            func replace(
                id: String,
                _ query: ElasticElasticsearchContracts4.Ingest.Pipeline.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts4.Ingest.Pipeline.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                id: String,
                _ query: ElasticElasticsearchContracts4.Ingest.Pipeline.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(_ query: ElasticElasticsearchContracts4.Ingest.Pipeline.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IngestPipeline]
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_ingest/pipeline/_simulate")
        "_ingest/pipeline"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.Pipeline.Request.GetIdQuery.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ingest/pipeline"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.Pipeline.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Ingest.Pipeline.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ingest/pipeline"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.Pipeline.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ingest/pipeline"
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.Pipeline.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline {
    public enum Request {}
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var summary: Bool?

        public init(masterTimeout: String? = nil, summary: Bool? = nil) {
            self.masterTimeout = masterTimeout
            self.summary = summary
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?
        public var ifVersion: Int64?

        public init(masterTimeout: String? = nil, timeout: String? = nil, ifVersion: Int64? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.ifVersion = ifVersion
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("_meta")
        public var meta: [String: JSON]?
        public var description: String?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var processors: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var version: Int64?
        public var deprecated: Bool?
        public var fieldAccessPattern: ElasticElasticsearchContracts4.Ingest.Pipeline.Request.Replace.FieldAccessPattern?

        public init(
            meta: [String: JSON]? = nil,
            description: String? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            processors: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            version: Int64? = nil,
            deprecated: Bool? = nil,
            fieldAccessPattern: ElasticElasticsearchContracts4.Ingest.Pipeline.Request.Replace.FieldAccessPattern? = nil
        ) {
            self.meta = meta
            self.description = description
            self.onFailure = onFailure
            self.processors = processors
            self.version = version
            self.deprecated = deprecated
            self.fieldAccessPattern = fieldAccessPattern
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Request {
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

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var summary: Bool?

        public init(masterTimeout: String? = nil, summary: Bool? = nil) {
            self.masterTimeout = masterTimeout
            self.summary = summary
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Request.Replace.FieldAccessPattern {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "classic": .classic
            case "flexible": .flexible
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .classic: "classic"
        case .flexible: "flexible"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Request.Replace {
    public enum FieldAccessPattern: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case classic
        case flexible
        case other(String)
    }
}
