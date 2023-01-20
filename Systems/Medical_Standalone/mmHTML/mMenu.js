var oneOpen = false;
var boneOpen = 0;
var tPedNet = 0;

function fRequestIBB(boneIdent, rDivID) {
    document.getElementById(rDivID).className = 'BPLHS';
    oneOpen = true;

    fetch(`https://${GetParentResourceName()}/getBoneInjuries`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json; charset=UTF-8',
        },
        body: JSON.stringify({
            BoneID: boneIdent
        })
    }).then(resp => resp.json()).then(resp => document.getElementById('InjuryList').innerHTML = resp);
}

function rInjuryByBone(boneIdent) {
    var sBoneIdent = boneIdent.toString();
    boneOpen = boneIdent;
    var dIdent = ('BPL:' + sBoneIdent);
    if (oneOpen == true) {
        var sDiv = document.getElementsByClassName('BPLHS');
        for (var i=0, len=sDiv.length|0; i<len; i=i+1|0) {
            sDiv[i].className = 'BPLH';
        }
        document.getElementById('InjuryList').innerHTML = '';
        oneOpen = false;
    } else {
        fRequestIBB(boneIdent, dIdent);
    }
}

function useMedical(medIdent) {
    var sMedIdent = (medIdent - 1).toString();
    var iMedIdent = ('MI:' + sMedIdent);
    if (document.getElementById(iMedIdent).innerHTML != '') {
        fetch(`https://${GetParentResourceName()}/usedMedical`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json; charset=UTF-8',
            },
            body: JSON.stringify({
                MedID: medIdent,
                BoneID: boneOpen,
                PedID: tPedNet
            })
        }).then(resp => resp.json()).then(resp => console.log(resp));
    }
}

function closeMenu() {
    document.getElementById('BOD').className = 'HiddenBody';
    document.getElementById('StatusList').innerHTML = '';

    tPedNet = 0;

    fetch(`https://${GetParentResourceName()}/closeMenu`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json; charset=UTF-8',
        },
        body: JSON.stringify({
            Close: true
        })
    }).then(resp => resp.json()).then(resp => console.log(resp));
}

window.addEventListener('message', (event) => {
    var eData = event.data

    if (eData.type == 'rInjuries') {
        document.getElementById('InjuryList').innerHTML = eData.data1;
    }
    if (eData.type == 'mOpen') {
        if (document.getElementById('BOD').className == 'HiddenBody') {
            document.getElementById('BOD').className = '';
            document.getElementById('StatusList').innerHTML = eData.data1;
            fRequestIBB(0, 'BPL:0');
            boneOpen = 0;
            tPedNet = eData.data2;
        } else {
            closeMenu();
        }
    }
    if (eData.type == 'mClose') {
        closeMenu();
    }
    if (eData.type == 'sMedItem') {
        var docID = 'MI:' + eData.data2;
        document.getElementById(docID).innerHTML = eData.data1;
    }
    if (eData.type == 'sMedClear') {
        var sDiv = document.getElementsByClassName('BPLT2');
        for (var i=0, len=sDiv.length|0; i<len; i=i+1|0) {
            sDiv[i].innerHTML = '';
        }
    }
    if (eData.type == 'sInjuryUpdate') {
        fRequestIBB(eData.data1, 'BPL:' + eData.data1);
    }
    if (eData.type == 'sMedRecord') {
        document.getElementById('MedicalUsed').innerHTML = eData.data1;
    }
});