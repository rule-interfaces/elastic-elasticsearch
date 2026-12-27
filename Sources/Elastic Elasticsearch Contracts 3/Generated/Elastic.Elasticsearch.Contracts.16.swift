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

extension ElasticElasticsearchContracts3.DataStream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Migrate: Migrate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Migrate.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Migrate: HTTP.Interface {}

extension ElasticElasticsearchContracts3.DataStream.Migrate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_data_stream/_migrate"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Migrate.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Migrate {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.DataStream.Migrate.RequestValues {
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
