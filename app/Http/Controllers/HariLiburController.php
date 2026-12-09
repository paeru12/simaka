<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\HariLibur;
use Illuminate\Support\Facades\Artisan;

class HariLiburController extends Controller
{
    public function index()
    {
        return view('hari-libur');
    }

    public function filter(Request $request)
    {
        $query = HariLibur::orderBy('tanggal_mulai', 'desc');

        if ($request->search) {

            $search = $request->search;

            $query->where(function ($q) use ($search) {

                $q->where('nama', 'like', "%{$search}%")
                    ->orWhere('jenis', 'like', "%{$search}%")
                    ->orWhere('sumber', 'like', "%{$search}%")
                    ->orWhereDate('tanggal_mulai', $search)
                    ->orWhereDate('tanggal_selesai', $search);
            });
        }

        return response()->json(
            $query->paginate(10)
        );
    }

    public function store(Request $request)
    {
        $validated = $request->validate([

            'nama' => 'required|string|max:150',

            'tanggal_mulai' => 'required|date',

            'tanggal_selesai' => 'required|date|after_or_equal:tanggal_mulai',

            'jenis' => 'required|in:NASIONAL,SEKOLAH',

        ]);

        try {

            $exists = HariLibur::where('nama', $validated['nama'])
                ->whereDate('tanggal_mulai', $validated['tanggal_mulai'])
                ->whereDate('tanggal_selesai', $validated['tanggal_selesai'])
                ->exists();

            if ($exists) {

                return response()->json([
                    'success' => false,
                    'message' => 'Data hari libur sudah ada.'
                ], 422);
            }

            HariLibur::create([

                'nama' => $validated['nama'],

                'tanggal_mulai' => $validated['tanggal_mulai'],

                'tanggal_selesai' => $validated['tanggal_selesai'],

                'jenis' => $validated['jenis'],

                'sumber' => 'MANUAL',

                'aktif' => true,

            ]);

            return response()->json([
                'success' => true,
                'message' => 'Hari libur berhasil ditambahkan.'
            ]);
        } catch (\Throwable $th) {

            return response()->json([
                'success' => false,
                'message' => $th->getMessage()
            ], 500);
        }
    }

    public function show(string $id)
    {
        return response()->json(
            HariLibur::findOrFail($id)
        );
    }

    public function update(Request $request, string $id)
    {
        $validated = $request->validate([

            'nama' => 'required|string|max:150',

            'tanggal_mulai' => 'required|date',

            'tanggal_selesai' => 'required|date|after_or_equal:tanggal_mulai',

            'jenis' => 'required|in:NASIONAL,SEKOLAH',

            'aktif' => 'required|boolean',

        ]);

        try {

            $exists = HariLibur::where('nama', $validated['nama'])
                ->whereDate('tanggal_mulai', $validated['tanggal_mulai'])
                ->whereDate('tanggal_selesai', $validated['tanggal_selesai'])
                ->where('id', '!=', $id)
                ->exists();

            if ($exists) {

                return response()->json([
                    'success' => false,
                    'message' => 'Data hari libur sudah ada.'
                ], 422);
            }

            $hariLibur = HariLibur::findOrFail($id);

            $hariLibur->update([

                'nama' => $validated['nama'],

                'tanggal_mulai' => $validated['tanggal_mulai'],

                'tanggal_selesai' => $validated['tanggal_selesai'],

                'jenis' => $validated['jenis'],

                'aktif' => $validated['aktif'],

            ]);

            return response()->json([
                'success' => true,
                'message' => 'Hari libur berhasil diperbarui.'
            ]);
        } catch (\Throwable $th) {

            return response()->json([
                'success' => false,
                'message' => $th->getMessage()
            ], 500);
        }
    }

    public function destroy(string $id)
    {
        try {

            $hariLibur = HariLibur::findOrFail($id);

            if ($hariLibur->sumber === 'NAGER') {

                return response()->json([
                    'success' => false,
                    'message' => 'Data dari NAGER tidak dapat dihapus secara manual.'
                ], 422);
            }

            $hariLibur->delete();

            return response()->json([
                'success' => true,
                'message' => 'Hari libur berhasil dihapus.'
            ]);
        } catch (\Throwable $th) {

            return response()->json([
                'success' => false,
                'message' => $th->getMessage()
            ]);
        }
    }

    //hari libur
    public function sync(Request $request)
    {
        try {

            $tahun = $request->tahun ?? now()->year;

            Artisan::call(
                'hari-libur:sync',
                [
                    'tahun' => $tahun
                ]
            );

            return response()->json([

                'success' => true,

                'message' => Artisan::output()

            ]);
        } catch (\Throwable $e) {

            return response()->json([

                'success' => false,

                'message' => $e->getMessage()

            ], 500);
        }
    }
}
