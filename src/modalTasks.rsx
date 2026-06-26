<ModalFrame
  id="modalTasks"
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  hideOnEscape={true}
  isHiddenOnMobile={true}
  overlayInteraction={true}
  padding="8px 12px"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
>
  <Header>
    <Text
      id="modalTitle1"
      value="### Create ClickUp Tasks"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton1"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="ca4bc396"
        event="click"
        method="hide"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalTasks"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <CheckboxGroup
      id="checkboxGroup1"
      groupLayout="singleColumn"
      itemMode="static"
      label="Add tasks in ClickUp to enhance product listings:"
      labelPosition="top"
      value="{{ tasksToAdd.value }}"
    >
      <Option id="63309" label="Rich Content" value="RichContent" />
      <Option
        id="0af90"
        label="Details (Description, Bullets, Categorization, Attributes)"
        value="Details"
      />
      <Option id="d93c7" value="Photo" />
      <Option id="6512f" disabled={false} hidden={false} value="Video" />
      <Option id="8511c" disabled={false} hidden={false} value="SEO" />
    </CheckboxGroup>
  </Body>
  <Footer>
    <Button id="buttonCreate" text="Create">
      <Event
        id="879beef4"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'await tasksToAdd.setValue(checkboxGroup1.value);\n\nbuttonCreate.setDisabled(true);\nawait createTasks.trigger({\n  onSuccess(data) {\n    buttonCreate.setDisabled(false);\n    modalTasks.hide();\n    scoreTable.clearSelection();\n    //utils.showNotification({title: "ClickUp Tasks Created", notificationType: "success"});\n  },\n  onFailure(error) {\n    buttonCreate.setDisabled(false);  \n    utils.showNotification({title: "ClickUp Tasks Failed", notificationType: "error", duration: 10});\n  }\n});\n',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button3"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Cancel"
    >
      <Event
        id="f6cf45aa"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalTasks"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>
