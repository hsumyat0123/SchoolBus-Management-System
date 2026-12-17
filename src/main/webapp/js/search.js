function searchTable() {
    let input = document.getElementById('search-input');
    let filter = input.value.toLowerCase();
    let table = document.querySelector('table tbody');
    let tr = table.getElementsByTagName('tr');

    for (let i = 0; i < tr.length; i++) {
        let tds = tr[i].getElementsByTagName('td');
        let found = false;

        for (let j = 0; j < tds.length; j++) {
            let cellText = tds[j].textContent.toLowerCase();
            if (cellText.indexOf(filter) > -1) {
                found = true;
                break;
            }
        }

        tr[i].style.display = found ? "" : "none";
    }
}
