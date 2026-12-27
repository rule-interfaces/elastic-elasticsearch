public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts1.Ccr {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unfollow: Unfollow.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts1.Ccr.Unfollow.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.Unfollow: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Ccr.Unfollow.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}")
        \.index
        "_ccr/unfollow"
        HTTP.Query.form(ElasticElasticsearchContracts1.Ccr.Unfollow.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Ccr.Unfollow {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts1.Ccr.Unfollow.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}
