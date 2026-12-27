public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts2.Ilm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Retry: Retry.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(index: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm.Retry: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Ilm.Retry.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}")
        \.index
        "_ilm/retry"
    }
}
