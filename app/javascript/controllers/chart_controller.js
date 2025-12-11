import { Controller } from "@hotwired/stimulus"
import { createChart, LineSeries } from "lightweight-charts"


export default class extends Controller {
    static targets = ["container"]
    static values = {
        data: Object
    }

    connect() {
        console.log(this.dataValue)
        this.chart = createChart(this.containerTarget, {
            width: this.containerTarget.clientWidth,
            height: this.containerTarget.clientHeight,
        })

        for (const [key, value] of Object.entries(this.dataValue)) {
            const lineSeries = this.chart.addSeries(LineSeries, {
                title: key,
            })
            const sortedData = [...value.data].sort((a, b) => {
                return new Date(a.time) - new Date(b.time)
            })
            lineSeries.setData(sortedData)
        }
    }
}