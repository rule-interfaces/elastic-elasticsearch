public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorResponseBase: Hashable, Sendable, JSON.Coded {
        public var error: Elastic.Elasticsearch.ErrorCause
        public var status: Int64

        public init(error: Elastic.Elasticsearch.ErrorCause, status: Int64) {
            self.error = error
            self.status = status
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetScriptContextContextMethod: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var returnType: String
        public var params: [Elastic.Elasticsearch.GetScriptContextContextMethodParam]

        public init(name: String, returnType: String, params: [Elastic.Elasticsearch.GetScriptContextContextMethodParam]) {
            self.name = name
            self.returnType = returnType
            self.params = params
        }
    }
}
