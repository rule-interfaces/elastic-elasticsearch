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
public import JSON_Macros

extension ElasticElasticsearchContracts7.Slm.Policy {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Execute: Execute.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                policyId: String,
                _ query: ElasticElasticsearchContracts7.Slm.Policy.Execute.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Slm.Policy.Execute.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Slm.Policy.Execute: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Slm.Policy.Execute.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_slm/policy"
        \.policyId
        "_execute"
        HTTP.Query.form(ElasticElasticsearchContracts7.Slm.Policy.Execute.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Slm.Policy.Execute {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Slm.Policy.Execute.RequestValues {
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

extension ElasticElasticsearchContracts7.Slm.Policy.Execute {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Slm.Policy.Execute.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var snapshotName: String

        public init(snapshotName: String) {
            self.snapshotName = snapshotName
        }
    }
}
