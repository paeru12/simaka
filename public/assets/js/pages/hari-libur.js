let currentPage = 1;

$(document).ready(function () {

    loadData();

    $("#search").on("keyup", function () {
        currentPage = 1;
        loadData();
    });

    $(document).on("click", ".page-link", function (e) {

        e.preventDefault();

        let page = $(this).data("page");

        if (!page) return;

        currentPage = page;

        loadData(page);

    });

});


function loadData(page = 1) {

    $.ajax({

        url: routes.Filter,

        type: "POST",

        data: {

            _token: csrfToken,

            search: $("#search").val(),

            page: page

        },

        success: function (res) {

            renderHariLiburRow(
                res.data,
                res.current_page,
                res.per_page
            );

            renderPagination(
                res,
                $(".pagination")
            );

        }

    });

}

$("#hariLiburForm").submit(function (e) {

    e.preventDefault();

    $.ajax({

        url: routes.Store,

        type: "POST",

        data: $(this).serialize(),

        beforeSend() {

            Swal.fire({

                title: "Processing...",

                text: "Menyimpan Hari Libur",

                allowOutsideClick: false,

                didOpen: () => Swal.showLoading()

            });

        },

        success(res) {

            Swal.close();

            if (res.success) {

                $("#addHariLiburModal").modal("hide");

                $("#hariLiburForm")[0].reset();

                Swal.fire(
                    "Berhasil",
                    res.message,
                    "success"
                );

                loadData(currentPage);

            } else {

                Swal.fire(
                    "Gagal",
                    res.message,
                    "error"
                );

            }

        },

        error(xhr) {

            Swal.fire(
                "Error",
                xhr.responseJSON.message,
                "error"
            );

        }

    });

});

$(document).on("click", ".editBtn", function () {

    let id = $(this).data("id");

    $.get(routes.Index + "/" + id, function (res) {

        $("#edit_id").val(res.id);

        $("#edit_nama").val(res.nama);

        $("#edit_tanggal_mulai")
            .val(res.tanggal_mulai.substring(0, 10));

        $("#edit_tanggal_selesai")
            .val(res.tanggal_selesai.substring(0, 10));

        $("#edit_jenis").val(res.jenis);

        $("#edit_aktif").val(res.aktif ? 1 : 0);

        if (res.sumber === "NAGER") {

            $("#edit_jenis").prop("readonly", true);

        } else {

            $("#edit_jenis").prop("readonly", false);

        }

        $("#editHariLiburModal").modal("show");

    });

});

$("#updateHariLiburForm").submit(function (e) {

    e.preventDefault();

    let id = $("#edit_id").val();

    $.ajax({

        url: routes.Index + "/" + id,

        type: "POST",

        data: $(this).serialize(),

        beforeSend() {

            Swal.fire({

                title: "Processing...",

                text: "Mengubah Hari Libur",

                allowOutsideClick: false,

                didOpen: () => Swal.showLoading()

            });

        },

        success(res) {

            Swal.close();

            if (res.success) {

                $("#editHariLiburModal").modal("hide");

                Swal.fire(
                    "Berhasil",
                    res.message,
                    "success"
                );

                loadData(currentPage);

            } else {

                Swal.fire(
                    "Gagal",
                    res.message,
                    "error"
                );

            }

        },

        error(xhr) {

            Swal.fire(
                "Error",
                xhr.responseJSON.message,
                "error"
            );

        }

    });

});

$(document).on("click", ".deleteBtn", function () {

    let id = $(this).data("id");

    Swal.fire({

        title: "Hapus Data?",

        text: "Data yang dihapus tidak dapat dikembalikan.",

        icon: "warning",

        showCancelButton: true,

        confirmButtonText: "Ya",

        cancelButtonText: "Batal"

    }).then((result) => {

        if (!result.isConfirmed) return;

        $.ajax({

            url: routes.Index + "/" + id,

            type: "DELETE",

            data: {

                _token: csrfToken

            },

            beforeSend() {

                Swal.fire({

                    title: "Processing...",

                    text: "Menghapus Hari Libur",

                    allowOutsideClick: false,

                    didOpen: () => Swal.showLoading()

                });

            },

            success(res) {

                Swal.close();

                if (res.success) {

                    Swal.fire(
                        "Berhasil",
                        res.message,
                        "success"
                    );

                    loadData(currentPage);

                } else {

                    Swal.fire(
                        "Gagal",
                        res.message,
                        "error"
                    );

                }

            }

        });

    });

});

$("#btnSyncHariLibur").click(function () {

    Swal.fire({

        title: "Sinkron Hari Libur?",

        text: "Mengambil data terbaru dari Nager.Date",

        icon: "question",

        showCancelButton: true

    }).then((result) => {

        if (!result.isConfirmed) return;

        $.ajax({

            url: routes.Sync,

            type: "POST",

            data: {
                _token: csrfToken
            },

            beforeSend() {

                Swal.fire({

                    title: "Sinkronisasi...",

                    allowOutsideClick: false,

                    didOpen: () => Swal.showLoading()

                });

            },

            success(res) {

                Swal.fire(

                    "Berhasil",

                    res.message,

                    "success"

                );

                loadData();

            }

        });

    });

});