@extends('templates.layoutApp')

@section('content')
<!--begin::App Content Header-->
<div class="app-content-header">
    <div class="container-fluid">
        <div class="row">
            <div class="col-sm-6">
                <h1 class="mb-0 fs-3">Starter Page</h1>
            </div>
            <div class="col-sm-6">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb float-sm-end">
                        <li class="breadcrumb-item"><a href="#">Home</a></li>
                        <li class="breadcrumb-item active" aria-current="page">
                            Starter Page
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
        <div class="row">
            <div class="col-12">
                <!--begin::Card-->
                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">Starter Card</h3>
                    </div>
                    <div class="card-body">
                        Start creating your amazing application!
                    </div>
                    <div class="card-footer">
                        The footer of the card
                    </div>
                </div>
                <!--end::Card-->
            </div>
        </div>
    </div>
</div>
<!--end::App Content-->
@endsection
