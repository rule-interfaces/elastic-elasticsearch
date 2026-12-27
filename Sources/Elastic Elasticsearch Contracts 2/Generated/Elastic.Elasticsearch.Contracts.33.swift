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

extension ElasticElasticsearchContracts2.Encryption {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts2.Encryption.Reset.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts2.Encryption.Reset: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Encryption.Reset.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_encryption/_reset"
        HTTP.Query.form(ElasticElasticsearchContracts2.Encryption.Reset.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Encryption.Reset {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Encryption.Reset.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var acceptDataLoss: Bool
        public var masterTimeout: String?
        public var timeout: String?

        public init(acceptDataLoss: Bool, masterTimeout: String? = nil, timeout: String? = nil) {
            self.acceptDataLoss = acceptDataLoss
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}
