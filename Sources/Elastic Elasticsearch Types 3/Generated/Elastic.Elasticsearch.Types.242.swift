public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityRestriction: Hashable, Sendable, JSON.Coded {
        public var workflows: [Elastic.Elasticsearch.SecurityRestrictionWorkflow]

        public init(workflows: [Elastic.Elasticsearch.SecurityRestrictionWorkflow]) {
            self.workflows = workflows
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFieldSecurity: Hashable, Sendable, JSON.Coded {
        public var except: Elastic.Elasticsearch.Fields?
        public var grant: Elastic.Elasticsearch.Fields?

        public init(except: Elastic.Elasticsearch.Fields? = nil, grant: Elastic.Elasticsearch.Fields? = nil) {
            self.except = except
            self.grant = grant
        }
    }
}
