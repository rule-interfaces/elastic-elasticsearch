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

extension ElasticElasticsearchContracts8.Transform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SetUpgradeMode: SetUpgradeMode.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts8.Transform.SetUpgradeMode.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.SetUpgradeMode: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Transform.SetUpgradeMode.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_transform/set_upgrade_mode"
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.SetUpgradeMode.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.SetUpgradeMode {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts8.Transform.SetUpgradeMode.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var enabled: Bool?
        public var timeout: String?

        public init(enabled: Bool? = nil, timeout: String? = nil) {
            self.enabled = enabled
            self.timeout = timeout
        }
    }
}
