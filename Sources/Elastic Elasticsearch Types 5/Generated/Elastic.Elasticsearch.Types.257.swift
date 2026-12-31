public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslIntervalsFilter: Hashable, Sendable, JSON.Coded {
        public var after: Elastic.Elasticsearch.QueryDslIntervalsContainer?
        public var before: Elastic.Elasticsearch.QueryDslIntervalsContainer?
        public var containedBy: Elastic.Elasticsearch.QueryDslIntervalsContainer?
        public var containing: Elastic.Elasticsearch.QueryDslIntervalsContainer?
        public var notContainedBy: Elastic.Elasticsearch.QueryDslIntervalsContainer?
        public var notContaining: Elastic.Elasticsearch.QueryDslIntervalsContainer?
        public var notOverlapping: Elastic.Elasticsearch.QueryDslIntervalsContainer?
        public var overlapping: Elastic.Elasticsearch.QueryDslIntervalsContainer?
        public var script: Elastic.Elasticsearch.Script?

        @inline(never)
        public init(
            after: Elastic.Elasticsearch.QueryDslIntervalsContainer? = nil,
            before: Elastic.Elasticsearch.QueryDslIntervalsContainer? = nil,
            containedBy: Elastic.Elasticsearch.QueryDslIntervalsContainer? = nil,
            containing: Elastic.Elasticsearch.QueryDslIntervalsContainer? = nil,
            notContainedBy: Elastic.Elasticsearch.QueryDslIntervalsContainer? = nil,
            notContaining: Elastic.Elasticsearch.QueryDslIntervalsContainer? = nil,
            notOverlapping: Elastic.Elasticsearch.QueryDslIntervalsContainer? = nil,
            overlapping: Elastic.Elasticsearch.QueryDslIntervalsContainer? = nil,
            script: Elastic.Elasticsearch.Script? = nil
        ) {
            self.after = after
            self.before = before
            self.containedBy = containedBy
            self.containing = containing
            self.notContainedBy = notContainedBy
            self.notContaining = notContaining
            self.notOverlapping = notOverlapping
            self.overlapping = overlapping
            self.script = script
        }
    }
}
