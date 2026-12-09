let currentPage = 1;

function rupiah(value) {
    return Number(value || 0).toLocaleString('id-ID');
}

function loadData(page = 1) {

    $.ajax({
        url: '/gajians/filter',
        type: 'POST',
        data: {
            _token: $('meta[name="csrf-token"]').attr('content'),
            page: page,
            bulan: $('#bulan').val(),
            tahun: $('#tahun').val(),
            search: $('#search').val()
        },

        beforeSend() {
            $('#tableBody').html(`
                <tr>
                    <td colspan="8" class="text-center">
                        Loading...
                    </td>
                </tr>
            `);
        },

        success(res) {

            let html = '';

            let no = (res.current_page - 1) * res.per_page;

            if (res.data.length == 0) {

                html = `
                    <tr>
                        <td colspan="8" class="text-center">
                            Data tidak ditemukan
                        </td>
                    </tr>
                `;

            } else {

                res.data.forEach((item, index) => {

                    html += `
                        <tr>

                            <th>${no + index + 1}.</th>

                            <td class="text-capitalize">
                                ${item.nama}
                            </td>

                            <td class="text-capitalize">
                                ${item.jabatan}
                            </td>

                            <td>
                                Rp ${rupiah(item.gapok)}
                            </td>

                            <td>
                                ${item.total_jp} JP
                            </td>

                            <td>
                                ${item.total_hadir} Hari
                            </td>

                            <td>
                                Rp ${rupiah(item.total_gaji)}
                            </td>

                            <td>

                                <a
                                    href="/gaji/slip-gaji/${item.guru_id}/slip/${$('#bulan').val()}/${$('#tahun').val()}"
                                    class="btn btn-sm btn-purple">

                                    <i class="ri-bar-chart-horizontal-fill"></i>

                                </a>

                            </td>

                        </tr>
                    `;
                });

            }

            $('#tableBody').html(html);

            renderPagination(res, $("#pagination"));
            renderDataInfo(res, $("#dataInfo"));

            currentPage = res.current_page;

        },

        error(xhr) {

            console.log(xhr.responseText);

            $('#tableBody').html(`
                <tr>
                    <td colspan="8" class="text-center text-danger">
                        Gagal memuat data
                    </td>
                </tr>
            `);

        }

    });

}

/* ===========================
        INIT
=========================== */

$(function () {

    const now = new Date();

    $('#bulan').val(now.getMonth() + 1);

    $('#tahun').val(now.getFullYear());

    loadData();

    $('#bulan,#tahun').change(function () {
        loadData(1);
    });

    $('#search').keyup(
        debounce(function () {
            loadData(1);
        }, 400)
    );

    $(document).on('click', '.page-link', function () {

        let page = $(this).data('page');

        if (page) {
            loadData(page);
        }

    });

});

/* ===========================
      DEBOUNCE
=========================== */

function debounce(fn, delay) {

    let timer;

    return function () {

        clearTimeout(timer);

        timer = setTimeout(fn, delay);

    };

}