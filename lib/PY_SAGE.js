const rawInput = textArea4.value.trim();

if (!rawInput) {
  utils.showNotification({
    title: "Error",
    description: "Please enter at least one PY Number or SAGE Code.",
    notificationType: "error"
  });
  return;
}

const rawList = rawInput
  .split(/[\n,;:|\s]+/)
  .map(s => s.trim().toUpperCase())
  .filter(Boolean);

if (rawList.length === 0) {
  utils.showNotification({
    title: "Error",
    description: "No valid input values found.",
    notificationType: "error"
  });
  return;
}

const isPY = radioGroup1.value === 'Option1';

if (isPY) {
  const invalidTrailingChar = rawInput.match(/[^\w\d]$/);
  const allowedSeparators = /[\n,;:|\s]/;

  if (invalidTrailingChar && !allowedSeparators.test(invalidTrailingChar[0])) {
    utils.showNotification({
      title: "Invalid Separator",
      description: `PY input ends with an invalid separator: "${invalidTrailingChar[0]}".\nValid separators are: newline, comma, semicolon, colon, pipe, or space.`,
      notificationType: "error"
    });
    return;
  }
}

const pyFormat = /^PY(-[A-Z]+)?-\d+(-\d+)?$/;
const pyList = rawList.filter(code => pyFormat.test(code));
const sageList = rawList.filter(code => !pyFormat.test(code));

if (isPY && pyList.length === 0) {
  utils.showNotification({
    title: "Error",
    description: "No valid PY-Numbers found. Format must be PY-1234, PY-A-1234, or PY-P-1234.",
    notificationType: "error"
  });
  return;
}

if (!isPY && pyList.length > 0) {
  utils.showNotification({
    title: "Invalid Input",
    description: `This text box is for SAGE Code. The following look like PY-Numbers and should be entered in the PY tab: ${pyList.join(", ")}`,
    notificationType: "error"
  });
  return;
}

const listToUse = isPY ? pyList : sageList;
const seen = new Set();
const duplicates = [];

listToUse.forEach(code => {
  if (seen.has(code)) {
    duplicates.push(code);
  } else {
    seen.add(code);
  }
});

if (duplicates.length > 0) {
  utils.showNotification({
    title: `Duplicate ${isPY ? "PY-Numbers" : "SAGE Codes"} Detected`,
    description: `The following ${isPY ? "PY-Numbers" : "SAGE Codes"} are duplicated and will be ignored: ${duplicates.join(', ')}`,
    notificationType: "warning"
  });
}

const safeList = listToUse.length > 0 ? listToUse : [];
//transform list to string otherwise you can't use stored procedure
//const safeString = "'"+safeList.join("','")+"'";
const values = isPY ? safeList.map(val => ({py : val})) : safeList.map(val => ({ref : val}));
//console.log(JSON.stringify(values));

PY_SAGE_Brand_Price.trigger({
  additionalScope: {
    //pyNumberIdList: isPY ? safeList : ['__NULL__'],
    //sageRefList: !isPY ? safeList : ['__NULL__']
    filterValues: JSON.stringify(values)
  },
  onSuccess: function(data) {
    //console.log("Query success", data);
  },
  onFailure: function() {
    utils.showNotification({
      title: "Query Failed",
      description: "Something went wrong while loading data.",
      notificationType: "error"
    });
  }
});

/*
//=====================
//Original Working Code
//=====================
const rawInput = textArea4.value.trim();

const inputList = rawInput
  .split(/[\n,;:|\s]+/)
  .map(s => s.trim())
  .filter(s => s !== '');

const safeList = inputList.length > 0 ? inputList : ['__NULL__'];
const isPY = radioGroup1.value === 'Option1';

PY_SAGE_Brand_Price.trigger({
  additionalScope: {
    pyNumberIdList: isPY ? safeList : ['__NULL__'],
    sageRefList: !isPY ? safeList : ['__NULL__']
  }
});
*/