<GlobalFunctions>
  <RESTQuery
    id="settlement_report"
    importedQueryInputs={{
      ordered: [
        { startDate: "{{ dateRange.value.start }} " },
        { endDate: "{{ dateRange.value.end }}" },
        { brandCode: "{{ radioGroup1.value }}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="java_WS_sezzle_settlement-report"
    playgroundQueryUuid="ddf14482-b403-4e83-b3b0-47ed01921a6d"
    query="settlement-report?startDate={{ startDate }}&endDate={{ endDate }}&brandCode={{ brandCode }}"
    resourceDisplayName="Java WS sezzle"
    resourceName="3fd73063-4553-4b97-a429-70a82cb92799"
    retoolVersion="3.114.13"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
  >
    <Event
      id="361c062a"
      event="success"
      method="run"
      params={{
        ordered: [
          {
            src: "var filename = moment(dateRange.value.start).format('YYYYMMDD')+'_Sezzle_'+radioGroup1.selectedLabel;\nif(settlement_report.data.message=='') {\n  utils.showNotification({ title: \"Empty\", description: \"Your range of dates provides an empty response from Sezzle.\", notificationType: \"warning\", duration: 5 });\n} else { \n  utils.downloadFile(settlement_report.data.message, filename, 'csv');\n}",
          },
        ],
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
  </RESTQuery>
  <State id="sharedFrom" value="null" />
  <State id="sharedTo" value="null" />
</GlobalFunctions>
