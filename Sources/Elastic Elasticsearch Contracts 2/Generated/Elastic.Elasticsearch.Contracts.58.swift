public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScriptLanguage: ScriptLanguage.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.ScriptLanguage.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts2.ScriptLanguage: HTTP.Interface {}

extension ElasticElasticsearchContracts2.ScriptLanguage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_script_language"
    }
}

extension ElasticElasticsearchContracts2.ScriptLanguage {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.ScriptLanguage.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var languageContexts: [Elastic.Elasticsearch.GetScriptLanguagesLanguageContext]
        public var typesAllowed: [String]

        public init(languageContexts: [Elastic.Elasticsearch.GetScriptLanguagesLanguageContext], typesAllowed: [String]) {
            self.languageContexts = languageContexts
            self.typesAllowed = typesAllowed
        }
    }
}
