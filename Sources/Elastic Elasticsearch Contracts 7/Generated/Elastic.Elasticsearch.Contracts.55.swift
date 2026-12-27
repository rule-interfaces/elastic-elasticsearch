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
import JSON

extension ElasticElasticsearchContracts7.Slm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExecuteRetention: ExecuteRetention.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts7.Slm.ExecuteRetention.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts7.Slm.ExecuteRetention: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Slm.ExecuteRetention.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_slm/_execute_retention"
        HTTP.Query.form(ElasticElasticsearchContracts7.Slm.ExecuteRetention.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Slm.ExecuteRetention {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Slm.ExecuteRetention.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}
