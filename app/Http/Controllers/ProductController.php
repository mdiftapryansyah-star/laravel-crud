<?php

namespace App\Http\Controllers;

use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class ProductController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        return view('products.index');
    }

    /**
     * Return all products as JSON for Tabulator.
     */
    public function apiData()
    {
        $products = Product::latest()->get();

        return response()->json($products);
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return redirect()->route('products.index');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'price' => 'required|integer|min:0',
            'stock' => 'required|integer|min:0',
            'description' => 'required|string',
            'image' => 'required|image|mimes:jpeg,png,jpg,webp|max:2048',
        ]);

        $imageFile = $request->file('image');
        $imageName = time() . '_' . Str::slug(pathinfo($imageFile->getClientOriginalName(), PATHINFO_FILENAME)) . '.' . $imageFile->getClientOriginalExtension();
        $destination = public_path('assets/images');

        if (!is_dir($destination)) {
            mkdir($destination, 0755, true);
        }

        $imageFile->move($destination, $imageName);
        $validated['image'] = $imageName;

        Product::create($validated);

        return redirect()
            ->route('products.index')
            ->with('success', 'Data produk berhasil ditambahkan.');
    }

    /**
     * Display the specified resource.
     */
    public function show(Product $product)
    {
        return redirect()->route('products.edit', $product);
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Product $product)
    {
        return view('products.edit', compact('product'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Product $product)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'price' => 'required|integer|min:0',
            'stock' => 'required|integer|min:0',
            'description' => 'required|string',
            'image' => 'nullable|image|mimes:jpeg,png,jpg,webp|max:2048',
        ]);

        if ($request->hasFile('image')) {
            $imageFile = $request->file('image');
            $imageName = time() . '_' . Str::slug(pathinfo($imageFile->getClientOriginalName(), PATHINFO_FILENAME)) . '.' . $imageFile->getClientOriginalExtension();
            $destination = public_path('assets/images');

            if (!is_dir($destination)) {
                mkdir($destination, 0755, true);
            }

            $imageFile->move($destination, $imageName);

            $sharedDummyImages = [
                'prod-1.jpg',
                'prod-2.jpg',
                'prod-3.jpg',
                'prod-4.jpg',
                'prod-5.jpg',
                'laptop-asus-rog.jpg',
                'mouse-logitech-wireless.jpg',
            ];

            if ($product->image && !in_array($product->image, $sharedDummyImages, true)) {
                $oldPath = public_path('assets/images/' . $product->image);
                if (is_file($oldPath)) {
                    unlink($oldPath);
                }
            }

            $validated['image'] = $imageName;
        } else {
            unset($validated['image']);
        }

        $product->update($validated);

        return redirect()
            ->route('products.index')
            ->with('success', 'Data produk berhasil diperbarui.');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Request $request, Product $product)
    {
        $sharedDummyImages = [
            'prod-1.jpg',
            'prod-2.jpg',
            'prod-3.jpg',
            'prod-4.jpg',
            'prod-5.jpg',
            'laptop-asus-rog.jpg',
            'mouse-logitech-wireless.jpg',
        ];

        if ($product->image && !in_array($product->image, $sharedDummyImages, true)) {
            $imagePath = public_path('assets/images/' . $product->image);
            if (is_file($imagePath)) {
                unlink($imagePath);
            }
        }

        $product->delete();

        if ($request->expectsJson() || $request->ajax()) {
            return response()->json([
                'success' => true,
                'message' => 'Data produk berhasil dihapus.',
            ]);
        }

        return redirect()
            ->route('products.index')
            ->with('success', 'Data produk berhasil dihapus.');
    }
}
