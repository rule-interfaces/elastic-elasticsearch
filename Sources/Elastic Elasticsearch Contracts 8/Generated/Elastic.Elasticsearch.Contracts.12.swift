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

extension ElasticElasticsearchContracts8.Transform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upgrade: Upgrade.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts8.Transform.Upgrade.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Upgrade.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Upgrade: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Transform.Upgrade.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_transform/_upgrade"
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Upgrade.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.Upgrade {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts8.Transform.Upgrade.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?
        public var timeout: String?

        public init(dryRun: Bool? = nil, timeout: String? = nil) {
            self.dryRun = dryRun
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Upgrade {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Transform.Upgrade.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var needsUpdate: Int64
        public var noAction: Int64
        public var updated: Int64

        public init(needsUpdate: Int64, noAction: Int64, updated: Int64) {
            self.needsUpdate = needsUpdate
            self.noAction = noAction
            self.updated = updated
        }
    }
}
