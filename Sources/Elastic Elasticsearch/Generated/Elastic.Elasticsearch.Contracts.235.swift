public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Ruleset {
    public struct Rule: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let rulesetId: String
    }
}

extension Elastic.Elasticsearch.Path.Ruleset {
    public var rule: Elastic.Elasticsearch.Path.Ruleset.Rule { .init(contract: contract, rulesetId: rulesetId) }
}
