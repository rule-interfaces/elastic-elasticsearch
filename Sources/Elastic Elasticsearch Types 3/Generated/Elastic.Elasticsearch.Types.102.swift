public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlCalendarEvent: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var endTime: Elastic.Elasticsearch.DateTime
        public var startTime: Elastic.Elasticsearch.DateTime
        public var calendarId: String?
        public var eventId: String?
        public var skipResult: Bool?
        public var skipModelUpdate: Bool?
        public var forceTimeShift: Int64?

        public init(
            description: String,
            endTime: Elastic.Elasticsearch.DateTime,
            startTime: Elastic.Elasticsearch.DateTime,
            calendarId: String? = nil,
            eventId: String? = nil,
            skipResult: Bool? = nil,
            skipModelUpdate: Bool? = nil,
            forceTimeShift: Int64? = nil
        ) {
            self.description = description
            self.endTime = endTime
            self.startTime = startTime
            self.calendarId = calendarId
            self.eventId = eventId
            self.skipResult = skipResult
            self.skipModelUpdate = skipModelUpdate
            self.forceTimeShift = forceTimeShift
        }
    }
}
