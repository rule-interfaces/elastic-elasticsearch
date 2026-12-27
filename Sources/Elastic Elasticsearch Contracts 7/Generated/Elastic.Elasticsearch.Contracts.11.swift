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

extension ElasticElasticsearchContracts7.Security.ApiKey {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clone: Clone.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Clone.Reply.CallAsFunction
            func put(
                _ query: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.PutQuery,
                _ request: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.Put
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Clone.Reply.Put
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/api_key/clone"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone.Put: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/api_key/clone"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.PutQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.Put.self)
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.CallAsFunctionQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.CallAsFunctionQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var name: String?
        public var expiration: Elastic.Elasticsearch.Duration?
        public var metadata: [String: JSON]?

        public init(apiKey: String, name: String? = nil, expiration: Elastic.Elasticsearch.Duration? = nil, metadata: [String: JSON]? = nil) {
            self.apiKey = apiKey
            self.name = name
            self.expiration = expiration
            self.metadata = metadata
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.PutQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.PutQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Put: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var name: String?
        public var expiration: Elastic.Elasticsearch.Duration?
        public var metadata: [String: JSON]?

        public init(apiKey: String, name: String? = nil, expiration: Elastic.Elasticsearch.Duration? = nil, metadata: [String: JSON]? = nil) {
            self.apiKey = apiKey
            self.name = name
            self.expiration = expiration
            self.metadata = metadata
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var id: String
        public var name: String
        public var encoded: String
        public var expiration: Int64?

        public init(apiKey: String, id: String, name: String, encoded: String, expiration: Int64? = nil) {
            self.apiKey = apiKey
            self.id = id
            self.name = name
            self.encoded = encoded
            self.expiration = expiration
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Put: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var id: String
        public var name: String
        public var encoded: String
        public var expiration: Int64?

        public init(apiKey: String, id: String, name: String, encoded: String, expiration: Int64? = nil) {
            self.apiKey = apiKey
            self.id = id
            self.name = name
            self.encoded = encoded
            self.expiration = expiration
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.CallAsFunctionQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.CallAsFunctionQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.PutQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.PutQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
