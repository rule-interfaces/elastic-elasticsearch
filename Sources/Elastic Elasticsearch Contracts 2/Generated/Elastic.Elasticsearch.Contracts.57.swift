public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScriptContext: ScriptContext.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.ScriptContext.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts2.ScriptContext: HTTP.Interface {}

extension ElasticElasticsearchContracts2.ScriptContext.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_script_context"
    }
}

extension ElasticElasticsearchContracts2.ScriptContext {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.ScriptContext.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var contexts: [Elastic.Elasticsearch.GetScriptContextContext]

        public init(contexts: [Elastic.Elasticsearch.GetScriptContextContext]) {
            self.contexts = contexts
        }
    }
}
