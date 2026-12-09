function renderHariLiburRow(data, currentPage = 1, perPage = 10) {

    let html = "";

    if (data.length === 0) {

        html += `
            <tr>
                <td colspan="8" class="text-center">
                    Data tidak ditemukan.
                </td>
            </tr>
        `;

        $("#tableBody").html(html);

        return;
    }

    data.forEach((item, index) => {

        let badgeJenis = item.jenis === "NASIONAL"
            ? `<span class="badge bg-primary">${item.jenis}</span>`
            : `<span class="badge bg-success">${item.jenis}</span>`;

        let badgeSumber = item.sumber === "NAGER"
            ? `<span class="badge bg-info">${item.sumber}</span>`
            : `<span class="badge bg-secondary">${item.sumber}</span>`;

        let badgeStatus = item.aktif
            ? `<span class="badge bg-success">Aktif</span>`
            : `<span class="badge bg-danger">Nonaktif</span>`;

        html += `
            <tr>

                <th>
                    ${(currentPage - 1) * perPage + index + 1}.
                </th>

                <td class="text-capitalize">
                    ${item.nama}
                </td>

                <td>
                    ${formatTanggalIndo(item.tanggal_mulai)}
                </td>

                <td>
                    ${formatTanggalIndo(item.tanggal_selesai)}
                </td>

                <td>
                    ${badgeJenis}
                </td>


                <td>
                    ${badgeStatus}
                </td>

                <td>
                    <button class="btn btn-purple btn-sm" data-bs-toggle="dropdown">
                        <i class="ri-bar-chart-horizontal-fill"></i>
                    </button>

                    <ul class="dropdown-menu dropdown-menu-end dropdown-menu-arrow profile">

                        <li>
                            <button class="dropdown-item d-flex align-items-center editBtn"
                                data-id="${item.id}">
                                <i class="bi bi-pencil-square"></i>
                                <span>Update</span>
                            </button>
                        </li>

                    ${item.sumber === "MANUAL" ? `
                            <li><hr class="dropdown-divider"></li>
                            <li>
                                <button class="dropdown-item d-flex align-items-center deleteBtn"
                                    data-id="${item.id}">
                                    <i class="ri ri-delete-bin-6-fill"></i>
                                    <span>Delete</span>
                                </button>
                            </li>
                        ` : ''}

                    </ul>
                </td>

            </tr>
        `;

    });

    $("#tableBody").html(html);

}