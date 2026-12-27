public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlPerPartitionCategorization: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var stopOnWarn: Bool?

        public init(enabled: Bool? = nil, stopOnWarn: Bool? = nil) {
            self.enabled = enabled
            self.stopOnWarn = stopOnWarn
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlGetCalendarsCalendar: Hashable, Sendable, JSON.Coded {
        public var calendarId: String
        public var jobIds: [String]
        public var description: String?

        public init(calendarId: String, jobIds: [String], description: String? = nil) {
            self.calendarId = calendarId
            self.jobIds = jobIds
            self.description = description
        }
    }
}
