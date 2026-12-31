public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityRoleTemplateQuery: Hashable, Sendable, JSON.Coded {
        public var template: Elastic.Elasticsearch.SecurityRoleTemplateScript?

        public init(template: Elastic.Elasticsearch.SecurityRoleTemplateScript? = nil) {
            self.template = template
        }
    }
}
