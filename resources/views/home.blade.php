@extends('layouts.app')

@section('title', 'Lab Equipment | Beranda')

@section('content')

<style>
    .hero {
        position: relative;
        overflow: hidden;
        background: linear-gradient(120deg, #5C9FCB, #91C5E4);
        border-radius: 28px;
        padding: 75px 55px;
        color: white;
        min-height: 390px;
        display: flex;
        align-items: center;
        margin-bottom: 65px;
        box-shadow: 0 18px 40px rgba(40, 101, 142, .18);
    }

    .hero::before, .hero::after {
        content: "";
        position: absolute;
        border-radius: 50%;
        background: rgba(255,255,255,.12);
    }

    .hero::before {
        width: 330px;
        height: 330px;
        right: -70px;
        top: -100px;
    }

    .hero::after {
        width: 220px;
        height: 220px;
        right: 180px;
        bottom: -140px;
    }

    .hero-content {
        position: relative;
        z-index: 2;
        max-width: 600px;
        animation: heroAppear 1s ease both;
    }

    .hero h1 {
        font-size: clamp(2.3rem, 5vw, 3.8rem);
        font-weight: 800;
        line-height: 1.15;
        margin-bottom: 20px;
    }

    .hero p {
        font-size: 1.05rem;
        line-height: 1.8;
        color: #F0F8FF;
    }

    .hero-icon {
        position: absolute;
        right: 9%;
        top: 50%;
        transform: translateY(-50%);
        font-size: 150px;
        opacity: .9;
        animation: float 4s ease-in-out infinite;
    }

    .hero-button {
        display: inline-block;
        background: white;
        color: #28658E;
        padding: 13px 25px;
        border-radius: 30px;
        text-decoration: none;
        font-weight: 700;
        margin-top: 15px;
        transition: .3s;
    }

    .hero-button:hover {
        background: #173D5B;
        color: white;
        transform: translateY(-4px);
    }

    .section-label {
        color: #4B91BD;
        font-size: 13px;
        font-weight: 800;
        letter-spacing: 3px;
        text-transform: uppercase;
    }

    .section-title {
        color: #173D5B;
        font-size: 2rem;
        font-weight: 800;
    }

    .info-strip {
        background: white;
        border-radius: 20px;
        padding: 24px;
        margin-bottom: 55px;
        box-shadow: 0 8px 25px rgba(23,61,91,.06);
    }

    .info-number {
        color: #28658E;
        font-size: 28px;
        font-weight: 800;
    }

    .equipment-card {
        background: white;
        border-radius: 20px;
        overflow: hidden;
        height: 100%;
        box-shadow: 0 8px 25px rgba(23,61,91,.07);
    }

    .equipment-image {
        height: 220px;
        width: 100%;
        object-fit: cover;
        background: #DCEFFA;
    }

    .equipment-body {
        padding: 23px;
    }

    .equipment-body h5 {
        color: #173D5B;
        font-weight: 800;
    }

    .equipment-detail {
        color: #66849A;
        font-size: 14px;
        margin-bottom: 9px;
    }

    .condition {
        display: inline-block;
        background: #EAF5FC;
        color: #28658E;
        border-radius: 20px;
        padding: 6px 13px;
        font-size: 12px;
        font-weight: 700;
    }

    .empty-state {
        background: white;
        border: 2px dashed #A8CDE5;
        border-radius: 22px;
        padding: 55px 20px;
        text-align: center;
        color: #66849A;
    }

    .bottom-banner {
        background: #DCEFFA;
        border-radius: 22px;
        padding: 35px;
        margin-top: 65px;
        text-align: center;
    }

    @keyframes heroAppear {
        from { opacity: 0; transform: translateY(30px); }
        to { opacity: 1; transform: translateY(0); }
    }

    @keyframes float {
        0%, 100% { margin-top: 0; }
        50% { margin-top: -18px; }
    }

    @media(max-width: 768px) {
        .hero {
            padding: 45px 25px;
        }

        .hero-icon {
            opacity: .18;
            right: 5%;
            font-size: 110px;
        }
    }
</style>

<section class="hero">
    <div class="hero-content">
        <span class="badge rounded-pill bg-light text-primary px-3 py-2 mb-3">
            LABORATORY INVENTORY SYSTEM
        </span>

        <h1>Explore Our Laboratory Equipment</h1>

        <p>
            Temukan informasi lengkap mengenai peralatan laboratorium,
            mulai dari jenis, kondisi, hingga lokasi penyimpanannya.
        </p>

        <a href="#daftar-peralatan" class="hero-button">
            Jelajahi Peralatan →
        </a>
    </div>

    <div class="hero-icon">🔬</div>
</section>

<section class="info-strip reveal">
    <div class="row text-center">
        <div class="col-6">
            <div class="info-number">{{ $peralatan->count() }}</div>
            <div class="text-muted">Total Peralatan</div>
        </div>

        <div class="col-6">
            <div class="info-number">
                {{ $peralatan->where('kondisi', 'Baik')->count() }}
            </div>
            <div class="text-muted">Kondisi Baik</div>
        </div>
    </div>
</section>

<section id="daftar-peralatan">
    <div class="text-center mb-4 reveal">
        <div class="section-label">OUR INVENTORY</div>
        <h2 class="section-title mt-2">Daftar Peralatan Laboratorium</h2>
        <p class="text-muted">
            Informasi peralatan laboratorium yang tersedia.
        </p>
    </div>

    <div class="row g-4">
        @forelse ($peralatan as $item)
            <div class="col-md-6 col-lg-4">
                <div class="equipment-card">
                    <img
                        src="{{ asset('storage/' . $item->gambar) }}"
                        class="equipment-image"
                        alt="{{ $item->nama_alat }}"
                    >

                    <div class="equipment-body">
                        <span class="condition">{{ $item->kondisi }}</span>

                        <h5 class="mt-3">{{ $item->nama_alat }}</h5>

                        <p class="equipment-detail">
                            <strong>Jenis:</strong> {{ $item->jenis }}
                        </p>

                        <p class="equipment-detail mb-0">
                            <strong>Lokasi:</strong> {{ $item->lokasi }}
                        </p>
                    </div>
                </div>
            </div>
        @empty
            <div class="col-12">
                <div class="empty-state">
                    <div style="font-size:55px;">🔬</div>
                    <h4 class="mt-3">Belum Ada Peralatan</h4>
                    <p>Data peralatan laboratorium belum tersedia.</p>
                </div>
            </div>
        @endforelse
    </div>
</section>

<section class="bottom-banner reveal">
    <h3 class="fw-bold">Laboratory Equipment Information</h3>
    <p class="text-muted mb-0">
        Sistem informasi untuk membantu pengelolaan data peralatan laboratorium.
    </p>
</section>

@endsection
