import { LightningElement, wire, api } from 'lwc';
import getMyEventProgress from '@salesforce/apex/EventProgressController.getMyEventProgress';

export default class EventProgressCard extends LightningElement {
    @api eventId;

    allEvents;
    error;

    @wire(getMyEventProgress)
    wiredProgress({ data, error }) {
        if (data) {
            this.allEvents = data.map((eventRecord) => {
                const total = Number(eventRecord.totalActivities) || 0;

                const percentage = (count) =>
                    total > 0
                        ? Math.round(((Number(count) || 0) / total) * 100)
                        : 0;

                const eventResults = eventRecord.eventResults || '';
                const eventEndTime = eventRecord.eventEnd
                    ? new Date(eventRecord.eventEnd).getTime()
                    : NaN;
                const eventHasEnded =
                    Number.isFinite(eventEndTime) && eventEndTime <= Date.now();

                return {
                    ...eventRecord,
                    eventResults,
                    showResults:
    Boolean(this.eventId) &&
    eventHasEnded &&
    eventResults.trim().length > 0,
                    progressValue: Math.min(
                        Math.max(
                            Number(eventRecord.progressPercent || 0) * 100,
                            0
                        ),
                        100
                    ),
                    completedPercent: percentage(
                        eventRecord.completedActivities
                    ),
                    inProgressPercent: percentage(
                        eventRecord.inProgressActivities
                    ),
                    notStartedPercent: percentage(
                        eventRecord.notStartedActivities
                    ),
                    cancelledPercent: percentage(
                        eventRecord.cancelledActivities
                    )
                };
            });

            this.error = undefined;
        } else if (error) {
            this.allEvents = undefined;
            this.error = error;
        }
    }

    get events() {
        const records = this.allEvents || [];

        return this.eventId
            ? records.filter((record) => record.eventId === this.eventId)
            : records;
    }

    get hasEvents() {
        return this.events.length > 0;
    }

    get noEvents() {
        return this.allEvents && this.events.length === 0;
    }

    get hasSelectedEvent() {
        return Boolean(this.eventId && this.hasEvents);
    }

    get errorMessage() {
        return this.error?.body?.message || 'Could not load event progress.';
    }
}