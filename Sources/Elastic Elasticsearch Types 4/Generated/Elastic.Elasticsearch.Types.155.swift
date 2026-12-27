public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorFilteringRules: Hashable, Sendable, JSON.Coded {
        public var advancedSnippet: Elastic.Elasticsearch.ConnectorFilteringAdvancedSnippet
        public var rules: [Elastic.Elasticsearch.ConnectorFilteringRule]
        public var validation: Elastic.Elasticsearch.ConnectorFilteringRulesValidation

        public init(
            advancedSnippet: Elastic.Elasticsearch.ConnectorFilteringAdvancedSnippet,
            rules: [Elastic.Elasticsearch.ConnectorFilteringRule],
            validation: Elastic.Elasticsearch.ConnectorFilteringRulesValidation
        ) {
            self.advancedSnippet = advancedSnippet
            self.rules = rules
            self.validation = validation
        }
    }
}
