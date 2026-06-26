<GlobalFunctions>
  <SqlQueryUnified
    id="PY_SAGE_Brand_Price"
    importedQueryInputs={{ ordered: [{ filterValues: "{{filterValues}}" }] }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="brand_prices_get"
    playgroundQueryUuid="71b6cfc3-be2e-4b59-bb47-d49bd4ad1429"
    query={include("./lib/PY_SAGE_Brand_Price.sql", "string")}
    resourceDisplayName="PYR_Database - read-only"
    resourceName="4fd46978-1b15-4736-a12b-45468dc5aed9"
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <JavascriptQuery
    id="PY_SAGE"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/PY_SAGE.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
</GlobalFunctions>
