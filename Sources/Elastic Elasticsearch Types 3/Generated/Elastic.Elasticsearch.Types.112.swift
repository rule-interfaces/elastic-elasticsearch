import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrometheusStatusBuildinfoBuildInfo: Hashable, Sendable, JSON.Coded {
        public var application: String
        public var version: String
        public var revision: String
        @Named("buildDate")
        public var buildDate: Elastic.Elasticsearch.DateTime

        public init(application: String, version: String, revision: String, buildDate: Elastic.Elasticsearch.DateTime) {
            self.application = application
            self.version = version
            self.revision = revision
            self.buildDate = buildDate
        }
    }
}
