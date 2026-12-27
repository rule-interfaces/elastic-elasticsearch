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
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2.Enrich.Policy {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Execute: Execute.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                name: String,
                _ query: ElasticElasticsearchContracts2.Enrich.Policy.Execute.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Enrich.Policy.Execute.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Execute: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Enrich.Policy.Execute.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_enrich/policy"
        \.name
        "_execute"
        HTTP.Query.form(ElasticElasticsearchContracts2.Enrich.Policy.Execute.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Execute {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Execute.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var waitForCompletion: Bool?

        public init(masterTimeout: String? = nil, waitForCompletion: Bool? = nil) {
            self.masterTimeout = masterTimeout
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Execute {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Execute.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var status: Elastic.Elasticsearch.EnrichExecutePolicyExecuteEnrichPolicyStatus?
        public var task: String?

        public init(status: Elastic.Elasticsearch.EnrichExecutePolicyExecuteEnrichPolicyStatus? = nil, task: String? = nil) {
            self.status = status
            self.task = task
        }
    }
}
