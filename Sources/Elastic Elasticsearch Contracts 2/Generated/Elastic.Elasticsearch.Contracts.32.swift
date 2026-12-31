import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scripts: Scripts.Interface, Sendable {
        public protocol Interface {
            var painless: ElasticElasticsearchContracts2.Scripts.Painless { get }
            func get(id: String, _ query: ElasticElasticsearchContracts2.Scripts.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Scripts.Reply.Get
            func post(
                id: String,
                _ query: ElasticElasticsearchContracts2.Scripts.Request.PostIdQuery2,
                _ request: ElasticElasticsearchContracts2.Scripts.Request.PostIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func replace(
                id: String,
                _ query: ElasticElasticsearchContracts2.Scripts.Request.ReplaceIdQuery2,
                _ request: ElasticElasticsearchContracts2.Scripts.Request.ReplaceIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(id: String, _ query: ElasticElasticsearchContracts2.Scripts.Request.DeleteQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func post(
                id: String,
                context: String,
                _ query: ElasticElasticsearchContracts2.Scripts.Request.PostIdContextQuery,
                _ request: ElasticElasticsearchContracts2.Scripts.Request.PostIdContext
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func replace(
                id: String,
                context: String,
                _ query: ElasticElasticsearchContracts2.Scripts.Request.ReplaceIdContextQuery,
                _ request: ElasticElasticsearchContracts2.Scripts.Request.ReplaceIdContext
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Scripts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_scripts"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Scripts.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Scripts.PostIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_scripts"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Scripts.Request.PostIdQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Scripts.Request.PostIdQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Scripts.ReplaceIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_scripts"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Scripts.Request.ReplaceIdQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Scripts.Request.ReplaceIdQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Scripts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_scripts"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Scripts.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Scripts.PostIdContext: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_scripts/painless/_execute")
        "_scripts"
        \.id
        \.context
        HTTP.Query.form(ElasticElasticsearchContracts2.Scripts.Request.PostIdContextQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Scripts.Request.PostIdContext.self)
    }
}

extension ElasticElasticsearchContracts2.Scripts.ReplaceIdContext: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_scripts"
        \.id
        \.context
        HTTP.Query.form(ElasticElasticsearchContracts2.Scripts.Request.ReplaceIdContextQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Scripts.Request.ReplaceIdContext.self)
    }
}

extension ElasticElasticsearchContracts2.Scripts {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostIdQuery2: Hashable, Sendable, Form.Coded {
        public var context: String?
        public var masterTimeout: String?
        public var timeout: String?

        public init(context: String? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.context = context
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostIdQuery: Hashable, Sendable, JSON.Coded {
        public var script: Elastic.Elasticsearch.StoredScript

        public init(script: Elastic.Elasticsearch.StoredScript) {
            self.script = script
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceIdQuery2: Hashable, Sendable, Form.Coded {
        public var context: String?
        public var masterTimeout: String?
        public var timeout: String?

        public init(context: String? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.context = context
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceIdQuery: Hashable, Sendable, JSON.Coded {
        public var script: Elastic.Elasticsearch.StoredScript

        public init(script: Elastic.Elasticsearch.StoredScript) {
            self.script = script
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Request {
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

extension ElasticElasticsearchContracts2.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostIdContextQuery: Hashable, Sendable, Form.Coded {
        public var context: String?
        public var masterTimeout: String?
        public var timeout: String?

        public init(context: String? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.context = context
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostIdContext: Hashable, Sendable, JSON.Coded {
        public var script: Elastic.Elasticsearch.StoredScript

        public init(script: Elastic.Elasticsearch.StoredScript) {
            self.script = script
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceIdContextQuery: Hashable, Sendable, Form.Coded {
        public var context: String?
        public var masterTimeout: String?
        public var timeout: String?

        public init(context: String? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.context = context
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceIdContext: Hashable, Sendable, JSON.Coded {
        public var script: Elastic.Elasticsearch.StoredScript

        public init(script: Elastic.Elasticsearch.StoredScript) {
            self.script = script
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Scripts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        public var found: Bool
        public var script: Elastic.Elasticsearch.StoredScript?

        public init(id: String, found: Bool, script: Elastic.Elasticsearch.StoredScript? = nil) {
            self.id = id
            self.found = found
            self.script = script
        }
    }
}
