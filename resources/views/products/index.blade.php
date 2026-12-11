@extends('templates.layoutApp')

@section('title', 'Products')

@push('style')
<link
    rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/tabulator-tables@6.6.1/dist/css/tabulator_bootstrap5.min.css"
    crossorigin="anonymous" />
@endpush

@section('content')
<!--begin::App Content Header-->
<div class="app-content-header">
    <div class="container-fluid">
        <div class="row">
            <div class="col-sm-6">
                <h1 class="mb-0 fs-3">Manage Products</h1>
            </div>
            <div class="col-sm-6">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb float-sm-end">
                        <li class="breadcrumb-item"><a href="{{ url('/') }}">Home</a></li>
                        <li class="breadcrumb-item active" aria-current="page">
                            Products
                        </li>
                    </ol>
                </nav>
            </div>
        </div>
    </div>
</div>
<!--end::App Content Header-->

<!--begin::App Content-->
<div class="app-content">
    <div class="container-fluid">
        @if (session('success'))
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                {{ session('success') }}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        @endif

        @if (session('error'))
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                {{ session('error') }}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        @endif

        <div id="alert-container"></div>

        <div class="row">
            <div class="col-12">
                <!--begin::Card-->
                <div class="card">
                    <div class="card-header">
                        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 w-100">
                            <button
                                type="button"
                                class="btn btn-primary"
                                data-bs-toggle="modal"
                                data-bs-target="#createProductModal">
                                <i class="bi bi-plus-circle me-1" aria-hidden="true"></i>
                                PRODUCT
                            </button>

                            <!-- Search Input -->
                            <div class="input-group" style="width: 260px; max-width: 100%;">
                                <span class="input-group-text">
                                    <i class="bi bi-search" aria-hidden="true"></i>
                                </span>
                                <input
                                    type="text"
                                    id="table-filter"
                                    class="form-control"
                                    placeholder="Filter rows...">
                            </div>
                        </div>
                    </div>
                    <!-- /.card-header -->

                    <div class="card-body">
                        <!-- Export Buttons -->
                        <div class="d-flex flex-wrap gap-2 mb-3">
                            <button id="export-csv" type="button" class="btn btn-sm btn-outline-secondary">
                                <i class="bi bi-filetype-csv me-1" aria-hidden="true"></i>
                                Export CSV
                            </button>
                            <button id="export-json" type="button" class="btn btn-sm btn-outline-secondary">
                                <i class="bi bi-filetype-json me-1" aria-hidden="true"></i>
                                Export JSON
                            </button>
                            <button id="print-table" type="button" class="btn btn-sm btn-outline-secondary">
                                <i class="bi bi-printer me-1" aria-hidden="true"></i>
                                Print
                            </button>
                        </div>

                        <!-- Product Table -->
                        <div id="product-table" aria-label="Products"></div>

                        <!-- Pagination -->
                        <div
                            id="table-pagination"
                            class="d-flex flex-wrap gap-2 justify-content-end mt-2">
                        </div>
                    </div>
                    <!-- /.card-body -->
                </div>
                <!--end::Card-->
            </div>
        </div>
    </div>
</div>
<!--end::App Content-->
@endsection

@section('modal')
    @include('products.modal')
@endsection

@push('script')
<script
    src="https://cdn.jsdelivr.net/npm/tabulator-tables@6.6.1/dist/js/tabulator.min.js"
    crossorigin="anonymous"></script>
<script>
    document.addEventListener('DOMContentLoaded', () => {
        const imageBaseUrl = "{{ asset('assets/images') }}";
        const defaultImageUrl = "{{ asset('assets/assets/img/default-150x150.png') }}";

        const table = new Tabulator('#product-table', {
            ajaxURL: "{{ route('products.api') }}",
            layout: 'fitColumns',
            filterMode: 'local',
            pagination: true,
            paginationMode: 'local',
            paginationElement: document.getElementById('table-pagination'),
            paginationSize: 10,
            paginationSizeSelector: [10, 25, 50, 100],
            movableColumns: true,
            columns: [
                {
                    title: 'ID',
                    field: 'id',
                    width: 80,
                    headerSort: true,
                },
                {
                    title: 'Image',
                    field: 'image',
                    width: 90,
                    hozAlign: 'center',
                    headerSort: false,
                    formatter: function (cell) {
                        const value = cell.getValue();
                        const src = value ? `${imageBaseUrl}/${value}` : defaultImageUrl;
                        return `<img src="${src}" alt="Product" width="48" height="48" class="rounded object-fit-cover border" onerror="this.onerror=null;this.src='${defaultImageUrl}';">`;
                    },
                },
                {
                    title: 'Product Name',
                    field: 'name',
                },
                {
                    title: 'Price',
                    field: 'price',
                    formatter: function (cell) {
                        const val = Number(cell.getValue() || 0);
                        return 'Rp ' + val.toLocaleString('id-ID');
                    },
                },
                {
                    title: 'Stock',
                    field: 'stock',
                    width: 110,
                    hozAlign: 'center',
                },
                {
                    title: 'Aksi',
                    field: 'id',
                    formatter: function (cell) {
                        const id = cell.getValue();
                        const editUrl = "{{ url('products') }}/" + id + "/edit";
                        return `
                            <a href="${editUrl}" class="btn btn-sm btn-success me-1">Edit</a>
                            <button type="button" onclick="deleteProduct(${id})" class="btn btn-sm btn-danger">Hapus</button>
                        `;
                    },
                    headerSort: false,
                    width: 180,
                    hozAlign: 'center',
                },
            ],
        });

        table.on('tableBuilt', () => {
            const grid = document.getElementById('product-table');
            grid.removeAttribute('aria-owns');
            const holder = grid.querySelector('.tabulator-tableholder');
            const tbl = grid.querySelector('.tabulator-table');
            if (holder) holder.setAttribute('role', 'rowgroup');
            if (tbl) tbl.setAttribute('role', 'presentation');
        });

        table.on('renderComplete', () => {
            document.querySelectorAll('#table-pagination button').forEach((button) => {
                button.classList.add('btn', 'btn-sm', 'btn-outline-secondary');
            });
        });

        document.getElementById('table-filter').addEventListener('input', (e) => {
            const value = e.target.value;
            if (value) {
                table.setFilter([
                    {
                        field: 'name',
                        type: 'like',
                        value: value,
                    },
                ]);
            } else {
                table.clearFilter();
            }
        });

        document.getElementById('export-csv').addEventListener('click', () => {
            table.download('csv', 'products.csv');
        });

        document.getElementById('export-json').addEventListener('click', () => {
            table.download('json', 'products.json');
        });

        document.getElementById('print-table').addEventListener('click', () => {
            table.print(false, true);
        });

        const showAlert = (type, message) => {
            const container = document.getElementById('alert-container');
            if (!container) return;
            container.innerHTML = `
                <div class="alert alert-${type} alert-dismissible fade show" role="alert">
                    ${message}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            `;
        };

        window.deleteProduct = async (id) => {
            if (!confirm('Apakah Anda yakin ingin menghapus produk ini?')) {
                return;
            }

            const csrfToken = document.querySelector('meta[name="csrf-token"]')?.getAttribute('content') || '';

            try {
                const response = await fetch(`{{ url('products') }}/${id}`, {
                    method: 'DELETE',
                    headers: {
                        'X-CSRF-TOKEN': csrfToken,
                        'X-Requested-With': 'XMLHttpRequest',
                        'Accept': 'application/json',
                    },
                });

                const result = await response.json();

                if (response.ok && result.success) {
                    table.setData();
                    showAlert('success', result.message || 'Data produk berhasil dihapus.');
                } else {
                    showAlert('danger', result.message || 'Gagal menghapus data produk.');
                }
            } catch (error) {
                showAlert('danger', 'Terjadi kesalahan saat menghapus data produk.');
            }
        };

        @if ($errors->any())
            const createModalEl = document.getElementById('createProductModal');
            if (createModalEl && window.bootstrap) {
                new bootstrap.Modal(createModalEl).show();
            }
        @endif
    });
</script>
@endpush
