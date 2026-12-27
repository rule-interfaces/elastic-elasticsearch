public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts6.Render {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Template: Template.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: ElasticElasticsearchContracts6.Render.Template.RequestValues.GetRequest
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Render.Template.Reply.GetRequest
            func callAsFunction(
                _ request: ElasticElasticsearchContracts6.Render.Template.RequestValues.CallAsFunctionRequest
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Render.Template.Reply.CallAsFunctionRequest
            func get(
                id: String,
                _ request: ElasticElasticsearchContracts6.Render.Template.RequestValues.GetId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Render.Template.Reply.GetId
            func callAsFunction(
                id: String,
                _ request: ElasticElasticsearchContracts6.Render.Template.RequestValues.CallAsFunctionId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Render.Template.Reply.CallAsFunctionId
        }
    }
}

extension ElasticElasticsearchContracts6.Render.Template: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Render.Template.GetRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_render/template"
        HTTP.Body.json(ElasticElasticsearchContracts6.Render.Template.RequestValues.GetRequest.self)
    }
}

extension ElasticElasticsearchContracts6.Render.Template.Request: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_render/template"
        HTTP.Body.json(ElasticElasticsearchContracts6.Render.Template.RequestValues.CallAsFunctionRequest.self)
    }
}

extension ElasticElasticsearchContracts6.Render.Template.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_render/template"
        \.id
        HTTP.Body.json(ElasticElasticsearchContracts6.Render.Template.RequestValues.GetId.self)
    }
}

extension ElasticElasticsearchContracts6.Render.Template.Id: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_render/template"
        \.id
        HTTP.Body.json(ElasticElasticsearchContracts6.Render.Template.RequestValues.CallAsFunctionId.self)
    }
}

extension ElasticElasticsearchContracts6.Render.Template {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts6.Render.Template.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRequest: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var file: String?
        public var params: [String: JSON]?
        public var source: Elastic.Elasticsearch.ScriptSource?

        public init(id: String? = nil, file: String? = nil, params: [String: JSON]? = nil, source: Elastic.Elasticsearch.ScriptSource? = nil) {
            self.id = id
            self.file = file
            self.params = params
            self.source = source
        }
    }
}

extension ElasticElasticsearchContracts6.Render.Template.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionRequest: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var file: String?
        public var params: [String: JSON]?
        public var source: Elastic.Elasticsearch.ScriptSource?

        public init(id: String? = nil, file: String? = nil, params: [String: JSON]? = nil, source: Elastic.Elasticsearch.ScriptSource? = nil) {
            self.id = id
            self.file = file
            self.params = params
            self.source = source
        }
    }
}

extension ElasticElasticsearchContracts6.Render.Template.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var file: String?
        public var params: [String: JSON]?
        public var source: Elastic.Elasticsearch.ScriptSource?

        public init(id: String? = nil, file: String? = nil, params: [String: JSON]? = nil, source: Elastic.Elasticsearch.ScriptSource? = nil) {
            self.id = id
            self.file = file
            self.params = params
            self.source = source
        }
    }
}

extension ElasticElasticsearchContracts6.Render.Template.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionId: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var file: String?
        public var params: [String: JSON]?
        public var source: Elastic.Elasticsearch.ScriptSource?

        public init(id: String? = nil, file: String? = nil, params: [String: JSON]? = nil, source: Elastic.Elasticsearch.ScriptSource? = nil) {
            self.id = id
            self.file = file
            self.params = params
            self.source = source
        }
    }
}

extension ElasticElasticsearchContracts6.Render.Template {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.Render.Template.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRequest: Hashable, Sendable, JSON.Coded {
        public var templateOutput: [String: JSON]

        public init(templateOutput: [String: JSON]) {
            self.templateOutput = templateOutput
        }
    }
}

extension ElasticElasticsearchContracts6.Render.Template.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionRequest: Hashable, Sendable, JSON.Coded {
        public var templateOutput: [String: JSON]

        public init(templateOutput: [String: JSON]) {
            self.templateOutput = templateOutput
        }
    }
}

extension ElasticElasticsearchContracts6.Render.Template.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var templateOutput: [String: JSON]

        public init(templateOutput: [String: JSON]) {
            self.templateOutput = templateOutput
        }
    }
}

extension ElasticElasticsearchContracts6.Render.Template.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionId: Hashable, Sendable, JSON.Coded {
        public var templateOutput: [String: JSON]

        public init(templateOutput: [String: JSON]) {
            self.templateOutput = templateOutput
        }
    }
}
