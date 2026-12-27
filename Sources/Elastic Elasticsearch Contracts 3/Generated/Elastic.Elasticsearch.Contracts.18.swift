public import Elastic_Elasticsearch_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElasticElasticsearchContracts3.DataStream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Promote: Promote.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(name: String, _ query: ElasticElasticsearchContracts3.DataStream.Promote.RequestValues.CallAsFunctionQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Promote: HTTP.Interface {}

extension ElasticElasticsearchContracts3.DataStream.Promote.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_data_stream/_promote"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Promote.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Promote {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.DataStream.Promote.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}
