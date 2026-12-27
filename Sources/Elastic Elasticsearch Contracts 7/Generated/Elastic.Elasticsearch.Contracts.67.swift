public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElasticElasticsearchContracts7.Ssl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.SslCertificatesCertificateInformation]
        }
    }
}

extension ElasticElasticsearchContracts7.Ssl.Certificates: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Ssl.Certificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ssl/certificates"
    }
}
