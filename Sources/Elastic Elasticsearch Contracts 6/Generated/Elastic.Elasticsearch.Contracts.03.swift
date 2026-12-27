public import Elastic_Elasticsearch_Types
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

extension ElasticElasticsearchContracts6.Nodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReloadSecureSettings: ReloadSecureSettings.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesReloadSecureSettingsResponseBase
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_nodes/reload_secure_settings"
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var secureSettingsPassword: String?

        public init(secureSettingsPassword: String? = nil) {
            self.secureSettingsPassword = secureSettingsPassword
        }
    }
}
