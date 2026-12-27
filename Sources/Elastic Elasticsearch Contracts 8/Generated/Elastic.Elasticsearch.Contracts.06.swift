public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts8.TextStructure {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestGrokPattern: TestGrokPattern.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.GetQuery,
                _ request: ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Reply.Get
            func callAsFunction(
                _ query: ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.TestGrokPattern: HTTP.Interface {}

extension ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_text_structure/test_grok_pattern"
        HTTP.Query.form(ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_text_structure/test_grok_pattern"
        HTTP.Query.form(ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts8.TextStructure.TestGrokPattern {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ecsCompatibility: String?

        public init(ecsCompatibility: String? = nil) {
            self.ecsCompatibility = ecsCompatibility
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var grokPattern: String
        public var text: [String]

        public init(grokPattern: String, text: [String]) {
            self.grokPattern = grokPattern
            self.text = text
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var ecsCompatibility: String?

        public init(ecsCompatibility: String? = nil) {
            self.ecsCompatibility = ecsCompatibility
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var grokPattern: String
        public var text: [String]

        public init(grokPattern: String, text: [String]) {
            self.grokPattern = grokPattern
            self.text = text
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.TestGrokPattern {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var matches: [Elastic.Elasticsearch.TextStructureTestGrokPatternMatchedText]

        public init(matches: [Elastic.Elasticsearch.TextStructureTestGrokPatternMatchedText]) {
            self.matches = matches
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var matches: [Elastic.Elasticsearch.TextStructureTestGrokPatternMatchedText]

        public init(matches: [Elastic.Elasticsearch.TextStructureTestGrokPatternMatchedText]) {
            self.matches = matches
        }
    }
}
